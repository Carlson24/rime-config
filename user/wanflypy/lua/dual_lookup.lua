-- lua_filter@*dual_lookup
-- Rime 侧上下文补全双检：读取 flypy/dual.tsv 的 prefix / suffix / code，
-- 当前输入编码匹配 code 且上屏历史尾部匹配 prefix 时，补出 suffix 候选。

local wanxiang = require("wanxiang")

local M = {}

local DEFAULT_HISTORY_DEPTH = 5
local DEFAULT_DATA_FILE = "flypy/dual.tsv"
local PATTERN_MAGIC = "([%%%^%$%(%)%.%[%]%*%+%-%?])"

local function escape_pattern(s)
  return (s:gsub(PATTERN_MAGIC, "%%%1"))
end

local function dedup_items(items)
  local out = {}
  local seen = {}
  for _, item in ipairs(items) do
    if not seen[item] then
      seen[item] = true
      out[#out + 1] = item
    end
  end
  return out
end

local function append_literal(variants, literal)
  if literal == "" then
    return variants
  end
  local out = {}
  for i, variant in ipairs(variants) do
    out[i] = variant .. literal
  end
  return out
end

local function cartesian(left, right)
  local out = {}
  local n = 0
  for _, a in ipairs(left) do
    for _, b in ipairs(right) do
      n = n + 1
      out[n] = a .. b
    end
  end
  return out
end

-- [a|b] 是多选一，[x] 是可选字符；支持嵌套方括号。
local function flatten_group(alternatives)
  local out = {}
  for _, alternative in ipairs(alternatives) do
    for _, variant in ipairs(alternative) do
      out[#out + 1] = variant
    end
  end
  if #alternatives == 1 then
    out[#out + 1] = ""
  end
  return dedup_items(out)
end

local parse_group
parse_group = function(s, pos, base_variants)
  local alternatives = {}
  local current = base_variants
  local i = pos
  local len = #s

  while i <= len do
    local ch = s:sub(i, i)
    if ch == "]" then
      alternatives[#alternatives + 1] = current
      return alternatives, i + 1
    elseif ch == "|" then
      alternatives[#alternatives + 1] = current
      current = base_variants
      i = i + 1
    elseif ch == "[" then
      local inner_alternatives, next_pos = parse_group(s, i + 1, {""})
      local inner_variants = flatten_group(inner_alternatives)
      current = cartesian(current, inner_variants)
      i = next_pos
    else
      local j = i + 1
      while j <= len do
        local c = s:sub(j, j)
        if c == "[" or c == "]" or c == "|" then
          break
        end
        j = j + 1
      end
      current = append_literal(current, s:sub(i, j - 1))
      i = j
    end
  end

  alternatives[#alternatives + 1] = current
  return alternatives, i
end

local function parse_prefix_variants(prefix)
  local variants = {""}
  local i = 1
  local len = #prefix

  while i <= len do
    local ch = prefix:sub(i, i)
    if ch == "[" then
      local alternatives, next_pos = parse_group(prefix, i + 1, {""})
      local group_variants = flatten_group(alternatives)
      variants = cartesian(variants, group_variants)
      i = next_pos
    elseif ch == "]" or ch == "|" then
      i = i + 1
    else
      local j = i + 1
      while j <= len do
        local c = prefix:sub(j, j)
        if c == "[" or c == "]" or c == "|" then
          break
        end
        j = j + 1
      end
      variants = append_literal(variants, prefix:sub(i, j - 1))
      i = j
    end
  end

  return dedup_items(variants)
end

local function compile_prefix(prefix)
  local compiled = {}
  local variants = parse_prefix_variants(prefix)

  for _, variant in ipairs(variants) do
    if variant ~= "" then
      local weight = #variant:gsub("_", "")
      if variant:find("_", 1, true) then
        local pieces = {}
        local pos = 1
        while true do
          local idx = variant:find("_", pos, true)
          if not idx then
            pieces[#pieces + 1] = escape_pattern(variant:sub(pos))
            break
          end
          pieces[#pieces + 1] = escape_pattern(variant:sub(pos, idx - 1))
          pos = idx + 1
        end
        compiled[#compiled + 1] = {
          pattern = table.concat(pieces, ".*") .. "$",
          weight = weight,
        }
      else
        compiled[#compiled + 1] = {
          literal = variant,
          weight = weight,
        }
      end
    end
  end

  return compiled
end

local function match_prefix(compiled, history)
  local best = nil
  for _, item in ipairs(compiled) do
    local matched = false
    if item.literal then
      local n = #item.literal
      matched = n > 0 and #history >= n and history:sub(-n) == item.literal
    elseif item.pattern then
      matched = history:match(item.pattern) ~= nil
    end
    if matched and (best == nil or item.weight > best) then
      best = item.weight
    end
  end
  return best
end

-- 渲染 suffix 中的可选字符（当前数据主要是前导 [，] / [。]）：
-- 如果历史尾部已经有该字符则省略，否则补上。
local function render_suffix(suffix, history)
  local out = {}
  local tail = history
  local i = 1
  local len = #suffix

  while i <= len do
    local ch = suffix:sub(i, i)
    if ch == "[" then
      local alternatives, next_pos = parse_group(suffix, i + 1, {""})
      local variants = flatten_group(alternatives)
      if #alternatives == 1 then
        local literal = nil
        for _, variant in ipairs(variants) do
          if variant ~= "" then
            literal = variant
            break
          end
        end
        if literal then
          local n = #literal
          local already = #tail >= n and tail:sub(-n) == literal
          if not already then
            out[#out + 1] = literal
            tail = tail .. literal
          end
        end
      else
        local literal = variants[1] or ""
        out[#out + 1] = literal
        tail = tail .. literal
      end
      i = next_pos
    else
      local j = i + 1
      while j <= len and suffix:sub(j, j) ~= "[" do
        j = j + 1
      end
      local literal = suffix:sub(i, j - 1)
      out[#out + 1] = literal
      tail = tail .. literal
      i = j
    end
  end

  return table.concat(out)
end

local function load_index(path)
  local file, close = wanxiang.load_file_with_fallback(path, "r")
  if not file then
    return nil, 0
  end

  local index = {}
  local count = 0

  for line in file:lines() do
    local clean = line:gsub("\r$", "")
    local prefix, suffix, code = clean:match("^([^\t]+)\t([^\t]+)\t([^\t]+)$")
    if prefix and suffix and code then
      code = code:lower()
      local bucket = index[code]
      if not bucket then
        bucket = {}
        index[code] = bucket
      end
      bucket[#bucket + 1] = {
        suffix = suffix,
        variants = compile_prefix(prefix),
        order = #bucket + 1,
      }
      count = count + 1
    end
  end

  close()
  return index, count
end

-- 读取最近 depth 条上屏历史并拼成时间正序尾串。
-- CommitRecord 在 librime-lua 中是 userdata（不是 Lua table），只能用 .text 访问。
local function get_history_text(env, context, depth)
  local history = context.commit_history
  if not history then
    if not env.history_error_logged then
      env.history_error_logged = true
      log.warning("[dual_lookup] context.commit_history is unavailable")
    end
    return ""
  end

  local ok_table, table_text, table_count = pcall(function()
    local records = history:to_table()
    if type(records) ~= "table" then
      return nil
    end
    local start = #records - depth + 1
    if start < 1 then
      start = 1
    end
    local parts = {}
    local count = 0
    for i = start, #records do
      local text = records[i].text
      if text and text ~= "" then
        count = count + 1
        parts[#parts + 1] = text
      end
    end
    return table.concat(parts), count
  end)

  if ok_table and table_text ~= nil then
    return table_text
  end

  -- 兼容没有 to_table 或 to_table 失败的版本：iter() 按由新到旧返回。
  local ok_iter, iter_text, iter_count = pcall(function()
    local texts = {}
    local count = 0
    for key, record in history:iter() do
      local rec = record or key
      local text = rec and rec.text
      if text and text ~= "" then
        count = count + 1
        texts[count] = text
        if count >= depth then
          break
        end
      end
    end

    local parts = {}
    for i = count, 1, -1 do
      parts[#parts + 1] = texts[i]
    end
    return table.concat(parts), count
  end)

  if not ok_iter then
    if not env.history_error_logged then
      env.history_error_logged = true
      log.error("[dual_lookup] history iter error: " .. tostring(iter_text))
    end
    return ""
  end

  return iter_text
end

local function find_dual_suffixes(env, code, rules, history)
  if not rules or #rules == 0 then
    return nil
  end
  if history == "" then
    return nil
  end

  local matches = {}
  for _, rule in ipairs(rules) do
    local weight = match_prefix(rule.variants, history)
    if weight ~= nil then
      matches[#matches + 1] = {
        rule = rule,
        weight = weight,
      }
    end
  end

  if #matches == 0 then
    return nil
  end

  table.sort(matches, function(a, b)
    if a.weight ~= b.weight then
      return a.weight > b.weight
    end
    return a.rule.order < b.rule.order
  end)

  local suffixes = {}
  local seen = {}
  for _, match in ipairs(matches) do
    local text = render_suffix(match.rule.suffix, history)
    if text ~= "" and not seen[text] then
      seen[text] = true
      suffixes[#suffixes + 1] = text
    end
  end

  return suffixes
end

function M.init(env)
  local cfg = env.engine.schema.config

  env.enable = true
  env.history_depth = DEFAULT_HISTORY_DEPTH
  env.data_file = DEFAULT_DATA_FILE
  env.comment = ""
  env.index = {}

  if cfg then
    local enable = cfg:get_bool("dual_lookup/enable")
    if enable ~= nil then
      env.enable = enable
    end

    local depth = cfg:get_int("dual_lookup/history_depth")
    if depth and depth > 0 then
      env.history_depth = depth
    end

    local data_file = cfg:get_string("dual_lookup/data_file")
    if data_file and data_file ~= "" then
      env.data_file = data_file
    end

    local comment = cfg:get_string("dual_lookup/comment")
    if comment then
      env.comment = comment
    end
  end

  if env.enable then
    local index, count = load_index(env.data_file)
    if index then
      env.index = index
      if count == 0 then
        log.warning("[dual_lookup] loaded 0 rules from " .. env.data_file)
      end
    else
      log.error("[dual_lookup] data file not found: " .. env.data_file)
    end
  end
end

function M.fini(env)
end

function M.func(input, env)
  if env.enable then
    local context = env.engine.context
    local skip = context:get_option("ascii_mode")
    if not skip and wanxiang.is_function_mode_active then
      skip = wanxiang.is_function_mode_active(context)
    end

    if not skip then
      local raw = context.input or ""
      local code = raw:lower():gsub("[^a-z0-9]", "")

      local preedit = raw
      local ok, display = pcall(function()
        return context:get_preedit().text
      end)
      if ok and display and display ~= "" then
        preedit = display
      end

      local rules = env.index[code]
      if rules and #rules > 0 then
        local history = get_history_text(env, context, env.history_depth)
        local suffixes = find_dual_suffixes(env, code, rules, history)
        if suffixes then
          for _, suffix in ipairs(suffixes) do
            local cand = Candidate("dual", 0, #raw, suffix, env.comment)
            cand.preedit = preedit
            yield(cand)
          end
        end
      end
    end
  end

  for cand in input:iter() do
    yield(cand)
  end
end

return M

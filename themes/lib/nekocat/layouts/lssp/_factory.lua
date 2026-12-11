-- SPDX-License-Identifier: GPL-3.0-or-later
-- LSSP 动态第二码 / 第三码键盘工厂（共享逻辑）
-- 3x5b1 / 3x5b2 共用同一份拼音数据 _data，
-- 由 variant 参数决定命名前缀、列序、显示名与基础模板。
-- variant = { tag, label, order, base }
--   tag   命名前缀标记，如 "" / "b2_"
--   label 显示名变体，如 "3x5b1" / "3x5b2"
--   order 每行 5 键的列序映射（b1 恒等 {1,2,3,4,5}，b2 {1,2,4,5,3}）
--   base  基础动态键盘模块名（如 nekocat.layouts.lssp.dynamic_first）

local DATA = safe_require("nekocat.layouts.lssp._data")
local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

---@class LsspVariant
---@field tag string
---@field label string
---@field order integer[]
---@field base string

---@class LsspVariantContext
---@field tag string
---@field order integer[]
---@field prefix string
---@field label string

---@class LsspVariantSpec
---@field title string
---@field data table
---@field key_prefix fun(tag: string): string
---@field template fun(ctx: LsspVariantContext): table[]
---@field rows fun(ctx: LsspVariantContext, rows_data: table): table[]

--- 生成一组动态键盘：公共的命名、模板合并与结果循环只保留一份
---@param variant LsspVariant
---@param spec LsspVariantSpec
---@return { [string]: TextKeyboard }
local function make_variant(variant, spec)
  local ctx = {
    tag = variant.tag,
    order = variant.order,
    prefix = "lssp_three_" .. variant.tag,
    label = variant.label
  }

  local template = K.extend(safe_require(variant.base), {
    name = "鸢鸣万象·" .. ctx.label .. "动态" .. spec.title .. "模板",
    rows = spec.template(ctx)
  })

  local result = {}
  for key, rows_data in pairs(spec.data) do
    result[spec.key_prefix(ctx.tag) .. key] = K.extend(template, {
      name = "鸢鸣万象·" .. ctx.label .. "动态" .. spec.title .. key,
      rows = spec.rows(ctx, rows_data)
    })
  end
  return result
end

local function make_second(variant)
  local default_rows = {
    { "default_aanang",    "default_aieiao",  "default_oouong",   "default_eeneng",  "default_ervan" },
    { "default_iaianiang", "default_iaiiiao", "default_ioiuiong", "default_ieining", "default_v" },
    { "default_uauanuang", "default_uaiui",   "default_uou",      "default_unueng",  "default_vevn" }
  }

  return make_variant(variant, {
    title = "第二码",
    data = DATA.SECOND_CODE_DATA,
    key_prefix = function(tag)
      return "lssp_two_" .. tag
    end,
    template = function(ctx)
      local template_rows = {}
      for ri, row_defaults in ipairs(default_rows) do
        local keys = {}
        for ci, df in ipairs(row_defaults) do
          keys[ctx.order[ci] + 1] = key {
            label = { { text = "∅" } },
            key_text_size = F.size.lssp_template,
            dynamic = ctx.prefix .. df
          }
        end
        template_rows[ri + 1] = { keys = keys }
      end
      return template_rows
    end,
    rows = function(ctx, rows_data)
      local rows = {}
      for idx, row_cells in ipairs(rows_data) do
        local keys = {}
        for ci, cell in ipairs(row_cells) do
          if cell == false then
            keys[ctx.order[ci] + 1] = key { label = { { color = "overlay1" } } }
          else
            keys[ctx.order[ci] + 1] = key {
              dynamic = ctx.prefix .. cell.d,
              label = { { text = cell.t } }
            }
          end
        end
        rows[idx + 1] = { keys = keys }
      end
      return rows
    end
  })
end

local function make_third(variant)
  return make_variant(variant, {
    title = "第三码",
    data = DATA.TONE_DATA,
    key_prefix = function(tag)
      return "lssp_three_" .. tag
    end,
    template = function()
      local function original_key()
        return key {
          label = { { text = "∅" } },
          key_text_size = F.size.lssp_original,
          dynamic = ".original"
        }
      end

      local function original_row()
        return {
          keys = {
            [2] = original_key(),
            [3] = original_key(),
            [4] = original_key(),
            [5] = original_key(),
            [6] = original_key()
          }
        }
      end

      return {
        [2] = original_row(),
        [3] = original_row(),
        [4] = original_row()
      }
    end,
    rows = function(ctx, rows_data)
      local rows = {}
      for idx, cells in ipairs(rows_data) do
        local keys = {}
        for i, val in ipairs(cells) do
          keys[ctx.order[i] + 1] = val and key { label = { { text = val } } }
              or key { label = { { color = "overlay1" } } }
        end
        rows[idx + 1] = { keys = keys }
      end
      return rows
    end
  })
end

return {
  make_second = make_second,
  make_third = make_third
}

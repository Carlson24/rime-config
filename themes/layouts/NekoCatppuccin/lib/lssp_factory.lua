-- SPDX-License-Identifier: GPL-3.0-or-later
-- LSSP 动态第二码 / 第三码键盘工厂（共享逻辑）
--
-- 3x5b1 / 3x5b2 共用 data.lssp，由 variant 参数决定命名前缀、列序、显示名
-- 与基础模板：
--   tag    命名标记，如 "b1_" / "b2_"
--   label  显示名变体，如 "3x5b1"
--   order  每行 5 键的列序映射（b1 为 { 1, 2, 3, 4, 5 }）
--   base   基础动态键盘模块名（如 keyboards.lssp.dynamic_first）
--
-- ctx.prefix 用于生成第二码键盘键位的 dynamic 目标前缀（指向第三码键盘
-- lssp_three_<tag>_*）；结果键盘的 id 由 spec.key_prefix 决定。

local DATA = require("data.lssp")
local K = require("lib.factory")
local F = require("layout_metrics")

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

--- 生成一组动态键盘：公共命名、模板合并与结果遍历只保留一份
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

  local template = K.extend(require(variant.base), {
    name = "李氏三拼·" .. ctx.label .. "动态" .. spec.title .. "模板",
    rows = spec.template(ctx)
  })

  local result = {}
  for key, rows_data in pairs(spec.data) do
    result[spec.key_prefix(ctx.tag) .. key] = K.extend(template, {
      name = "李氏三拼·" .. ctx.label .. "动态" .. spec.title .. key,
      rows = spec.rows(ctx, rows_data)
    })
  end
  return result
end

local function make_second(variant)
  local DEFAULT_ROWS = {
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
      for row_index, row_defaults in ipairs(DEFAULT_ROWS) do
        local keys = {}
        for column_index, default_key in ipairs(row_defaults) do
          keys[ctx.order[column_index] + 1] = key {
            fonts = { key = F.size.lssp_template },
            label = { { text = "∅" } },
            dynamic = ctx.prefix .. default_key
          }
        end
        template_rows[row_index + 1] = row { keys = keys }
      end
      return template_rows
    end,
    rows = function(ctx, rows_data)
      local rows = {}
      for row_index, row_cells in ipairs(rows_data) do
        local keys = {}
        for column_index, cell in ipairs(row_cells) do
          if cell == false then
            keys[ctx.order[column_index] + 1] = key { label = { { color = "overlay1" } } }
          else
            keys[ctx.order[column_index] + 1] = key {
              dynamic = ctx.prefix .. cell.d,
              label = { { text = cell.t } }
            }
          end
        end
        rows[row_index + 1] = row { keys = keys }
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
          fonts = { key = F.size.lssp_original },
          label = { { text = "∅" } },
          dynamic = ".original"
        }
      end

      local function original_row()
        return row {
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
      for row_index, cells in ipairs(rows_data) do
        local keys = {}
        for column_index, value in ipairs(cells) do
          keys[ctx.order[column_index] + 1] = value
              and key { label = { { text = value } } }
              or key { label = { { color = "overlay1" } } }
        end
        rows[row_index + 1] = row { keys = keys }
      end
      return rows
    end
  })
end

return {
  make_second = make_second,
  make_third = make_third
}

IDS 数据源文件

解压到 Rime 用户数据目录，使文件位于：
  <用户数据目录>/ids_reverse/

C++ 插件会在维护部署时自动生成 build/ids_data.bin。
Lua 版仍可从仓库获取 data/generate_data_v4.py 生成
（需要 pypinyin==0.55.0）。

文件说明：
  IDS_raw.TXT                       BabelStone IDS 基础数据
  ids_zitools.txt                   zi.tools Level 2
  ids_lv1.txt                       zi.tools Level 1
  EquivalentUnifiedIdeograph.txt    康熙部首/兼容字等价映射
  ids_variants.txt                  异体字关系
  wanxiang_charset.dict.yaml        常用字优先级
  pinyin_readings.txt               pypinyin 0.55.0 派生读音表
  nfkd_compat.txt                   NFKD 兼容汉字映射
  excel_sheet2_pinyin.json          部件读音补充（Python 生成器使用）

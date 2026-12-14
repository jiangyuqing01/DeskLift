// DeskLift | dimensions are in mm
dl_field : edit_box { edit_width = 9; fixed_width = true; width = 29; }
desklift : dialog {
  label = "DeskLift    /    显示器增高架";
  : text { label = "DESKLIFT     01     /     参数化设计                                      单位  mm"; }
  : row {
    : boxed_column {
      label = "外形尺寸";
      : dl_field { key = "w"; label = "总宽度"; }
      : dl_field { key = "d"; label = "总深度"; }
      : dl_field { key = "h"; label = "总高度"; }
      : dl_field { key = "t"; label = "板材厚度"; }
    }
    : boxed_column {
      label = "键盘收纳";
      : dl_field { key = "k"; label = "键盘宽度"; }
      : dl_field { key = "g"; label = "单侧余量"; }
      : toggle { key = "eq"; label = "等宽分格（对比方案）"; }
      : text { key = "fit"; width = 30; }
    }
  }
  : boxed_column {
    label = "顶板后沿";
    : toggle { key = "on"; label = "开圆角走线槽"; }
    : row {
      : dl_field { key = "sw"; label = "槽宽"; }
      : dl_field { key = "sd"; label = "槽深"; }
    }
    : row {
      : dl_field { key = "r"; label = "槽底圆角"; }
      : dl_field { key = "dx"; label = "相对左格中心偏移"; }
    }
  }
  : boxed_column {
    label = "净尺寸预览";
    : text { key = "info"; width = 66; }
    : text { key = "msg"; width = 66; }
  }
  : row {
    : button { key = "reset"; label = "恢复默认"; }
    spacer;
    : button { key = "accept"; label = "生成模型与图纸"; is_default = true; }
    : button { key = "cancel"; label = "取消"; is_cancel = true; }
  }
}

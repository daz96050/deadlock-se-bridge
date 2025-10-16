data:extend({
  {
    type          = "int-setting",
    name          = "dl-se-min-crating",
    setting_type  = "startup",
    minimum_value = 10,
    maximum_value = 50,
    default_value = 20,
    order         = "a"
  },
  {
    type          = "bool-setting",
    name          = "dl-se-move-crating-machines",
    setting_type  = "startup",
    default_value = false,
    order         = "b"
  },
  {
    type          = "bool-setting",
    name          = "dl-se-hide-crates",
    setting_type  = "startup",
    default_value = false,
    order         = "b"
  },
  {
    type          = "bool-setting",
    name          = "dl-se-extended-stacking",
    setting_type  = "startup",
    default_value = false,
    order         = "c"
  },
  {
    type = "string-setting",
    name = "dl-se-loader-update",
    setting_type = "startup",
    default_value = "on-init",
    allowed_values = {"on-init", "on-configuration-changed", "off"}
  },
  {
    type          = "bool-setting",
    name          = "dl-se-ore-stack-override",
    setting_type  = "startup",
    default_value = true,
    order         = "d"
  },
  {
    type            = "string-setting",
    name            = "ds-se-stacked-rocket-parts-override",
    setting_type    = "startup",
    default_value   = "disable",
    allowed_values  = {"disable", "enable"}
  }
  


})


--[[    

  type = "int-setting",
  name = ,
  setting_type  = ,
  minimum_value = ,
  maximum_value = ,
  default_value = 

  type = "bool-setting",
	name = ,
	setting_type  = "startup",
  default_value = false

  type = "string-setting",
  name = ,
  setting_type = ,
  default_value = ,
  allowed_values = {}

]]
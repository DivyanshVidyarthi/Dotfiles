hl.layer_rule({ match = { namespace = "notifications" }, blur = true })
hl.layer_rule({ match = { namespace = "notifications" }, ignore_alpha = 0 })

hl.layer_rule({ match = { namespace = "osd" }, blur = true })
hl.layer_rule({ match = { namespace = "osd" }, ignore_alpha = 0 })

hl.layer_rule({ match = { namespace = "waybar" }, blur = false })

hl.layer_rule({ match = { namespace = "walker" }, blur = true })
hl.layer_rule({ match = { namespace = "walker" }, ignore_alpha = 0.41 })
hl.layer_rule({ name = "no-anim-for-selection", match = { namespace = "selection", }, no_anim = true, })

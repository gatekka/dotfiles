-- https://wiki.hypr.land/configuring/core/monitors/

hl.monitor({
	output = "DP-2",
	mode = "2560x1440@180",
	position = "0x0",
	scale = 1,
	bitdepth = 10,
})

hl.monitor({
	output = "HDMI-A-2",
	mode = "1920x1080@60",
	position = "-1920x180",
	scale = 1,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "3840x2160@60",
	position = "2560x180",
	scale = 1,
})

hl.config({
	render = {
		cm_auto_hdr = 0,
	},
})

local current_version = hl.version()

if current_version == "0.55.4" then
    hl.notification.create({
	text = "You're using version: " .. current_version,
	timeout = 10000,
	font_size = 26,
    })
else
    hl.notification.create({
        text = "You're using version: " .. current_version,
        timeout = 10000,
	font_size = 26,
    })
end

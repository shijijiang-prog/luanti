-- Luanti
-- SPDX-License-Identifier: LGPL-2.1-or-later

local function get_formspec(tabview, name, tabdata)
	local playername = core.settings:get("name") or ""
	local last_address = core.settings:get("address") or ""
	local last_port = core.settings:get("remote_port") or "30000"

	local fs =
		-- 左侧：玩家信息卡片
		"box[0.25,0.25;5.25,6.6;#33333388]" ..
		"label[0.55,0.6;" .. fgettext("Player Profile") .. "]" ..

		-- 玩家头像占位
		"box[1.875,1.1;2.5,2.5;#55555588]" ..
		"image[1.875,1.1;2.5,2.5;" ..
			core.formspec_escape(defaulttexturedir .. "logo.png") .. "]" ..

		-- 玩家名标签 + 输入框
		"label[0.55,3.9;" .. fgettext("Player Name") .. "]" ..
		"field[0.55,4.2;4.65,0.75;te_name;;" ..
			core.formspec_escape(playername) .. "]" ..

		-- 保存按钮
		"button[1.5,5.2;2.5,0.75;btn_save_name;" ..
			fgettext("Save") .. "]" ..

		-- 右侧：上次连接信息
		"box[5.75,0.25;9.5,3.2;#33333388]" ..
		"label[6.05,0.6;" .. fgettext("Last Server") .. "]" ..
		"label[6.05,1.2;" .. fgettext("Address") .. ": " ..
			core.formspec_escape(last_address) .. "]" ..
		"label[6.05,1.7;" .. fgettext("Port") .. ": " ..
			core.formspec_escape(last_port) .. "]" ..

		-- 右侧：客户端版本信息
		"box[5.75,3.7;9.5,3.15;#33333388]" ..
		"label[6.05,4.05;" .. fgettext("Client Info") .. "]"

	local version = core.get_version()
	fs = fs ..
		"label[6.05,4.6;" ..
			core.formspec_escape(version.project .. " " .. version.string) .. "]" ..
		"label[6.05,5.1;" .. fgettext("Active renderer:") .. " " ..
			core.formspec_escape(core.get_active_renderer()) .. "]"

	return fs
end

local function button_handler(this, fields, name, tabdata)
	if fields.btn_save_name then
		local new_name = fields.te_name
		if new_name and new_name ~= "" then
			core.settings:set("name", new_name)
			core.update_formspec(this:get_formspec())
		end
		return true
	end
end

return {
	name = "profile",
	caption = fgettext("Profile"),

	cbf_formspec = get_formspec,
	cbf_button_handler = button_handler,

	on_change = function(type)
		if type == "ENTER" then
			mm_game_theme.set_engine()
		end
	end,
}

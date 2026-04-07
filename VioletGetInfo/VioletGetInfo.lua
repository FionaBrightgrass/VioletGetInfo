_addon.name = 'VioletGetInfo'
_addon.author = 'Violet'
_addon.version = '1.0'
_addon.commands = {'vg', 'violetgetinfo'}

windower.register_event('addon command', function(cmd)
    if cmd == 'printserver' then
        local info = windower.ffxi.get_info()

        windower.add_to_chat(207, '=== FFXI Info ===')
        windower.add_to_chat(207, 'Day: ' .. info.day)
        windower.add_to_chat(207, 'Moon: ' .. info.moon .. '%')
        windower.add_to_chat(207, 'Moon Phase: ' .. info.moon_phase)
        windower.add_to_chat(207, 'Time: ' .. info.time)
        windower.add_to_chat(207, 'Zone ID: ' .. info.zone)
        windower.add_to_chat(207, 'In Mog House: ' .. tostring(info.mog_house))
        windower.add_to_chat(207, 'Logged In: ' .. tostring(info.logged_in))
        windower.add_to_chat(207, 'Menu Open: ' .. tostring(info.menu_open))
        windower.add_to_chat(207, 'Chat Open: ' .. tostring(info.chat_open))
        windower.add_to_chat(207, 'Weather: ' .. info.weather)
        windower.add_to_chat(207, 'Language: ' .. info.language)
        windower.add_to_chat(207, 'Server ID: ' .. info.server)

        if info.target_arrow then
            windower.add_to_chat(207, ('Target Arrow: X=%.2f  Y=%.2f  Z=%.2f')
            :format(info.target_arrow.x, info.target_arrow.y, info.target_arrow.z))
        end
    end
end)

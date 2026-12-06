local start_pos = nil

mp.add_key_binding("n", "gif-mark", function()
    local pos = mp.get_property_number("time-pos")
    if not start_pos then
        start_pos = pos
        mp.osd_message(string.format("GIF start: %.2f s", pos))
        return
    end

    local s, e = start_pos, pos
    start_pos = nil
    if e < s then
        s, e = e, s
    end

    local input = mp.get_property("path")
    local output = input:gsub("%.[^./]+$", "") .. string.format("_%d.gif", s)
    local vf = "fps=10,scale=480:-1:flags=lanczos,split[s0][s1];"
        .. "[s0]palettegen[p];[s1][p]paletteuse"

    mp.osd_message("Creating GIF...")
    mp.command_native_async({
        name = "subprocess",
        args = {
            "ffmpeg",
            "-y",
            "-ss",
            tostring(s),
            "-t",
            tostring(e - s),
            "-i",
            input,
            "-vf",
            vf,
            output,
        },
        playback_only = false,
    }, function(success, result)
        if success and result.status == 0 then
            mp.osd_message("GIF saved: " .. output)
        else
            mp.osd_message("GIF failed")
        end
    end)
end)

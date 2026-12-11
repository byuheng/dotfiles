source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
#    # smth smth
end

# MPV YouTube audio search: yta <search terms>
function yta
    # Default: ytsearch will only contain the first result
    # Increase results for a playlist by adding a number at the end of ytsearch (ex. ytsearch15)
    mpv --profile=audio "ytdl://ytsearch15:"(string join -- ' ' $argv)
end

# MPV YouTube video search: ytv <search terms>
function ytv
    mpv "ytdl://ytsearch15:"(string join -- ' ' $argv)
end

# MPV YouTube Music Search: ytm <search terms>
function ytm
    set -l query (string escape --style=url -- (string join -- ' ' $argv))
    set -l url "https://music.youtube.com/search?q="$query"#songs"
    mpv --profile=audio --ytdl-raw-options=playlist-items=1:15 $url
end

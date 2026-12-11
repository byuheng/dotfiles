# --- Terminal & UI ---
terminal=yes
force-window=no
no-video
no-osc
no-osd-bar
term-osd=no
keep-open=yes

# --- Audio ---
ao=pipewire
ytdl-format=ba[acodec=opus]/ba/bestaudio/b
gapless-audio=yes
volume=80
volume-max=130

# --- Logic & Playlists ---
shuffle=yes
loop-playlist=inf

# --- Network & Cache ---
cache=yes
demuxer-max-bytes=120MiB
demuxer-readahead-secs=30

# --- YT-DLP ---
ytdl-raw-options=cookies-from-browser=firefox,ignore-errors=,yes-playlist=

# --- Clean Logging ---
msg-level=all=no
msg-level=status=info
msg-level=ytdl_hook=error

# --- One-Line Status Bar ---
term-status-msg=▶ ${?metadata/by-key/artist:${metadata/by-key/artist} - }${?title:${title}}${!title:${filename}} [${playtime-remaining} left]

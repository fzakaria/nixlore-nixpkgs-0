From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 12 Nov 2025 20:00:03 +0000
Message-ID: <460892.c3523680463@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3523680463
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460892`
Commit: `661d5d55adb0fbc3252f3ce618bda59ccc58a971`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- clipgrab
- jellyfin-media-player
- stremio
- tartube
- tartube.dist

  :x: 397 packages failed to build:

- adl
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- backgroundremover
- backgroundremover.dist
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- castero
- castero.dist
- catt
- catt.dist
- celluloid
- clapper
- clapper-enhancers
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- home-assistant-component-tests.media_extractor
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- minitube
- monophony
- monophony.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv-handler
- mpvpaper
- newelle
- oneanime
- oneanime.debug
- oneanime.pubcache
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.bgutil-ytdlp-pot-provider
- python312Packages.bgutil-ytdlp-pot-provider.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-milvus.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tubeup
- python312Packages.tubeup.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.yark
- python312Packages.yark.dist
- python312Packages.yt-dlp
- python312Packages.yt-dlp-light
- python312Packages.yt-dlp-light.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- qimgv
- qtgreet
- radio-cli
- radioboat
- sharedown
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- svp
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tomato-c
- tts
- tts.dist
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

  :white_check_mark: 7 packages built:

- mpv
- mpvScripts.mpv-playlistmanager
- python312Packages.yt-dlp.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)

---

Error logs: `x86_64-linux`

adl
<pre>** WARNING: connection is not using a post-quantum key exchange algorithm.
** This session may be vulnerable to &quot;store now, decrypt later&quot; attacks.
** The server may need to be upgraded. See https://openssh.com/pq.html</pre>

auto-editor
<pre>CC: @mrender@sformat.nim
CC: @medit.nim
CC: @mcmds@sinfo.nim
CC: @mcmds@sdesc.nim
CC: @mcmds@scache.nim
CC: @mcmds@slevels.nim
CC: @mcmds@ssubdump.nim
CC: @mcmds@swhisper.nim
CC: @mmain.nim
Hint:  [Link]
Hint: mm: orc; threads: on; opt: speed; options: -d:release
109459 lines; 19.370s; 221.219MiB peakmem; proj: src/main; out: /nix/store/zjmil5w83hvqm5cxk7v6f5kp5zscbm60-auto-editor-29.3.1/bin/main [SuccessX]
Running phase: checkPhase
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/zjmil5w83hvqm5cxk7v6f5kp5zscbm60-auto-editor-29.3.1
shrinking /nix/store/zjmil5w83hvqm5cxk7v6f5kp5zscbm60-auto-editor-29.3.1/bin/auto-editor
checking for references to /build/ in /nix/store/zjmil5w83hvqm5cxk7v6f5kp5zscbm60-auto-editor-29.3.1...
patching script interpreter paths in /nix/store/zjmil5w83hvqm5cxk7v6f5kp5zscbm60-auto-editor-29.3.1
stripping (with command strip and flags -S -p) in  /nix/store/zjmil5w83hvqm5cxk7v6f5kp5zscbm60-auto-editor-29.3.1/bin</pre>

botamusique
<pre>Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/fpksy87c7p8b0bp2s7qlxmn0mnrh392k-nodejs-22.21.1/bin/node to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Rewriting #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
wrapping `/nix/store/sw9g2cj2bsv820izvx87kmljzc453g43-botamusique-7.2.2/share/botamusique/mumbleBot.py&#x27;...
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/sw9g2cj2bsv820izvx87kmljzc453g43-botamusique-7.2.2
checking for references to /build/ in /nix/store/sw9g2cj2bsv820izvx87kmljzc453g43-botamusique-7.2.2...
patching script interpreter paths in /nix/store/sw9g2cj2bsv820izvx87kmljzc453g43-botamusique-7.2.2
/nix/store/sw9g2cj2bsv820izvx87kmljzc453g43-botamusique-7.2.2/share/botamusique/scripts/commit_new_translation.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash&quot;
/nix/store/sw9g2cj2bsv820izvx87kmljzc453g43-botamusique-7.2.2/share/botamusique/scripts/update_translation_to_server.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash&quot;
stripping (with command strip and flags -S -p) in  /nix/store/sw9g2cj2bsv820izvx87kmljzc453g43-botamusique-7.2.2/bin</pre>

catt
<pre>Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/1nxy7n5cg48an2pmvm3id9f193h5dq7f-catt-0.13.1
checking for references to /build/ in /nix/store/1nxy7n5cg48an2pmvm3id9f193h5dq7f-catt-0.13.1...
patching script interpreter paths in /nix/store/1nxy7n5cg48an2pmvm3id9f193h5dq7f-catt-0.13.1
stripping (with command strip and flags -S -p) in  /nix/store/1nxy7n5cg48an2pmvm3id9f193h5dq7f-catt-0.13.1/lib /nix/store/1nxy7n5cg48an2pmvm3id9f193h5dq7f-catt-0.13.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/3wc2y88v99jbcgfdw1gzzfsmkyjnhdmv-catt-0.13.1-dist
checking for references to /build/ in /nix/store/3wc2y88v99jbcgfdw1gzzfsmkyjnhdmv-catt-0.13.1-dist...
patching script interpreter paths in /nix/store/3wc2y88v99jbcgfdw1gzzfsmkyjnhdmv-catt-0.13.1-dist
Rewriting #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
wrapping `/nix/store/1nxy7n5cg48an2pmvm3id9f193h5dq7f-catt-0.13.1/bin/catt&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: catt
[nixbuild.net] Build 4908762 finished in 29 seconds with status &#x27;built&#x27;. Max memory usage was 0.3 of 0.5 GB. Average CPU utilization was 2% of 4 CPUs. See this link for more details and logs: https://nixbuild.net/builds/4908762?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDhBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgz9GB1QYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFENrNqwISJAgAEiBbo2VB_KGoKgGsNf7ZBopJsFVWuNNG7AwtN_Oc07ScRhpA0Ur22WAydXAoBUiiZWowcgOuOmRfTkO_KQ0EQ7VpQciuLfgOx_5f8CPckw9eVmVd4lD-tSCERAhdgYBBuZ4TBSIiCiBzzThI44xFPLoLtv3KZh8Vt2lPO8VBDG8Qne24FCatAw==</pre>

clapper-enhancers
<pre>** WARNING: connection is not using a post-quantum key exchange algorithm.
** This session may be vulnerable to &quot;store now, decrypt later&quot; attacks.
** The server may need to be upgraded. See https://openssh.com/pq.html
[nixbuild.net] Build 4908763 queued at 25-11-12 19:57:45Z. Allocated 2 CPUs, 7.0 GB memory.</pre>

gallery-dl
<pre>test/test_text.py ..........................                             [ 79%]
test/test_util.py ...................................................... [100%]
=============================== warnings summary ===============================
test/test_job.py:362
  /build/source/test/test_job.py:362: PytestCollectionWarning: cannot collect test class &#x27;TestExtractor&#x27; because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractor(Extractor):
test/test_job.py:395
  /build/source/test/test_job.py:395: PytestCollectionWarning: cannot collect test class &#x27;TestExtractorParent&#x27; because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractorParent(Extractor):
test/test_job.py:411
  /build/source/test/test_job.py:411: PytestCollectionWarning: cannot collect test class &#x27;TestExtractorException&#x27; because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractorException(Extractor):
test/test_job.py:420
  /build/source/test/test_job.py:420: PytestCollectionWarning: cannot collect test class &#x27;TestExtractorAlt&#x27; because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractorAlt(Extractor):
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========== 257 passed, 7 skipped, 2 deselected, 4 warnings in 3.84s ===========
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

kdePackages.audiotube
<pre>  Manually-specified variables were not used by the project:
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
-- Build files have been written to: /build/audiotube-25.08.3/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j3
[1/120] Populating .qmlls.ini file at /build/audiotube-25.08.3/build/.qt/.qmlls.build.ini
[2/120] Automatic MOC for target ytm
[3/120] Copying audiotube qml sources into build dir
[4/120] Building CXX object src/CMakeFiles/ytm.dir/ytm_autogen/mocs_compilation.cpp.o
[5/120] Copying audiotube qml resources into build dir
[6/120] Generating mo...
[7/120] Generating ts...
[8/120] Automatic MOC for target qtdbusextended
[9/120] Building CXX object src/qtmpris/qtdbusextended/CMakeFiles/qtdbusextended.dir/qtdbusextended_autogen/mocs_compilation.cpp.o
[10/120] Building CXX object src/qtmpris/qtdbusextended/CMakeFiles/qtdbusextended.dir/dbusextendedabstractinterface.cpp.o
[11/120] Building CXX object src/qtmpris/qtdbusextended/CMakeFiles/qtdbusextended.dir/dbusextendedpendingcallwatcher.cpp.o
[12/120] Linking CXX static library lib/libqtdbusextended.a
[13/120] Automatic MOC for target qt-mpris</pre>

python312Packages.yt-dlp
<pre>Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/5c929as51x9mxnw7dssny6233r7b4fij-yt-dlp-2025.11.12
checking for references to /build/ in /nix/store/5c929as51x9mxnw7dssny6233r7b4fij-yt-dlp-2025.11.12...
gzipping man pages under /nix/store/5c929as51x9mxnw7dssny6233r7b4fij-yt-dlp-2025.11.12/share/man/
patching script interpreter paths in /nix/store/5c929as51x9mxnw7dssny6233r7b4fij-yt-dlp-2025.11.12
stripping (with command strip and flags -S -p) in  /nix/store/5c929as51x9mxnw7dssny6233r7b4fij-yt-dlp-2025.11.12/lib /nix/store/5c929as51x9mxnw7dssny6233r7b4fij-yt-dlp-2025.11.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qqxb9p7m8lj8rhv8pmhbf0wkz73h87k1-yt-dlp-2025.11.12-dist
checking for references to /build/ in /nix/store/qqxb9p7m8lj8rhv8pmhbf0wkz73h87k1-yt-dlp-2025.11.12-dist...
patching script interpreter paths in /nix/store/qqxb9p7m8lj8rhv8pmhbf0wkz73h87k1-yt-dlp-2025.11.12-dist
Rewriting #!/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/bin/python3.12 to #!/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12
wrapping `/nix/store/5c929as51x9mxnw7dssny6233r7b4fij-yt-dlp-2025.11.12/bin/yt-dlp&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
[nixbuild.net] Build 4908755 finished in 27 seconds with status &#x27;built&#x27;. Max memory usage was 0.9 of 4.1 GB. Average CPU utilization was 58% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/4908755?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDhBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgg9CB1QYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFENPNqwISJAgAEiC6khKm7ye6he9MD-4dBDISNKUgO0b3iJps-Mlt_X1BZhpAnrcI1-rSPrw1AFLA06wXXr97s_UlKK376fMkwvGriiNizNJFJTXQ4vu76FQpEp7sgI5PRztBzO0tKdNuQZRdCyIiCiAw8zLR1o8L0DyBP5gzgJ5ePgXPSJdZn_qdm8WbX2mbaw==</pre>

python312Packages.yt-dlp-light
<pre>Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/m7cbrl7bf9aw813y3z3flcnp03f6k3p8-yt-dlp-2025.11.12
checking for references to /build/ in /nix/store/m7cbrl7bf9aw813y3z3flcnp03f6k3p8-yt-dlp-2025.11.12...
gzipping man pages under /nix/store/m7cbrl7bf9aw813y3z3flcnp03f6k3p8-yt-dlp-2025.11.12/share/man/
patching script interpreter paths in /nix/store/m7cbrl7bf9aw813y3z3flcnp03f6k3p8-yt-dlp-2025.11.12
stripping (with command strip and flags -S -p) in  /nix/store/m7cbrl7bf9aw813y3z3flcnp03f6k3p8-yt-dlp-2025.11.12/lib /nix/store/m7cbrl7bf9aw813y3z3flcnp03f6k3p8-yt-dlp-2025.11.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/nmp5y5yaqnp1jsday7paawcj4gc7kq4x-yt-dlp-2025.11.12-dist
checking for references to /build/ in /nix/store/nmp5y5yaqnp1jsday7paawcj4gc7kq4x-yt-dlp-2025.11.12-dist...
patching script interpreter paths in /nix/store/nmp5y5yaqnp1jsday7paawcj4gc7kq4x-yt-dlp-2025.11.12-dist
Rewriting #!/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/bin/python3.12 to #!/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12
wrapping `/nix/store/m7cbrl7bf9aw813y3z3flcnp03f6k3p8-yt-dlp-2025.11.12/bin/yt-dlp&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
[nixbuild.net] Build 4908754 finished in 27 seconds with status &#x27;built&#x27;. Max memory usage was 0.8 of 4.1 GB. Average CPU utilization was 56% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/4908754?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDhBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYghNCB1QYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFENLNqwISJAgAEiA7dRwiA2chmgHeeadjwmw2CqYVClo96Cw83hhV1F_IyxpAD8YPUIPUMWzAaFbOUvo9A_shoWbv5idQ271Dd2wuMvUGBngNvZTpcb4Y7FI2OfOc8BG7Ko8h-QDPKV-5YD9yDiIiCiBThRt0rmvUcOJsp83RtlgP9FiqTCNpGaWtYadNX4ON3g==</pre>

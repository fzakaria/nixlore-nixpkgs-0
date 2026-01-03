From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: No Screen Capture Source
Date: Sat, 03 Jan 2026 23:33:54 +0000
Message-ID: <476699.c3707446338@nixpkgs.nixlore.dev>
In-Reply-To: <476699@nixpkgs.nixlore.dev>
References: <476699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476699#issuecomment-3707446338
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have working screen capture in anything else? I also run Pantheon, and I noticed that on 25.11, screen capture doesn't work in *any* application for me anymore (OBS, simplescreenrecorder, webrtc in firefox, discord). I'm thinking it's some issue with Pantheon specifically, and not OBS.

(FWIW, on unstable ~ between 25.05 and 25.11, I remember screen capture working in the Pantheon wayland session. I don't have an exact Nixpkgs commit for this to do bisections though…)

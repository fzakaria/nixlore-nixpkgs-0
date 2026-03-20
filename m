From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Fri, 20 Mar 2026 15:16:44 +0000
Message-ID: <478907.c4098915086@nixpkgs.nixlore.dev>
In-Reply-To: <478907@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#issuecomment-4098915086
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll fix the commit history here in a bit. The bigger problem is that when I merge master, it now fails to build :face_with_diagonal_mouth: 

I'll push that up now that everything else seems to evaluate/build in its current state.

Seems like it's failing to find pipewire symbols now?

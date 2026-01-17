From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stuntrally: 2.7 -> 3.3, modernize, and move to by name; ogre-next: init at 3.0.0
Date: Sat, 17 Jan 2026 09:44:32 +0000
Message-ID: <445054.c3762957654@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054#issuecomment-3762957654
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works well for me without adding `SDL_VIDEODRIVER x11`, on wayland with niri, both on desktop with `GL_RENDERER = NVIDIA GeForce RTX 4060 Ti/PCIe/SSE2` and laptop with `GL_RENDERER = AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.61, 6.12.63)`, both with `OpenGL 3+ Rendering Subsystem`

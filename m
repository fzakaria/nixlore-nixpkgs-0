From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2026.429.0 -> 2026.518.0
Date: Wed, 20 May 2026 09:42:52 +0000
Message-ID: <522174.c4496897598@nixpkgs.nixlore.dev>
In-Reply-To: <522174@nixpkgs.nixlore.dev>
References: <522174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522174#issuecomment-4496897598
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can stick to upstream's default by not setting a default OSU_SDL3. We are only setting SDL_VIDEODRIVER to wayland currently. This update works well for me on X11 AMD GPU, but testing reports on different setups would be welcome from everyone.

just tried on framework laptop 13 worked well for me too

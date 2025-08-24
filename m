From: "mora-unie-youer" <mora-unie-youer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: All applications can't work with EGL since some update
Date: Sun, 24 Aug 2025 14:31:33 +0000
Message-ID: <436438.c3218154722@nixpkgs.nixlore.dev>
In-Reply-To: <436438@nixpkgs.nixlore.dev>
References: <436438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436438#issuecomment-3218154722
X-GitHub-Login: mora-unie-youer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tried broken nixpkgs snapshot (Jule 26th) again:
- If I use latest Niri version from flake: doesn't work (tested wezterm and Floorp for EGL)
- If I use Niri from nixpkgs: doesn't work
- If I use Sway from nixpkgs: doesn't work

Also I tried to reboot, of course, and it didn't lead to any change.

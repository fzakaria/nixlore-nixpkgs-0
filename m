From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyprland: fail to launch pypr binary
Date: Tue, 02 Dec 2025 09:33:22 +0000
Message-ID: <466040.c3601086833@nixpkgs.nixlore.dev>
In-Reply-To: <466040@nixpkgs.nixlore.dev>
References: <466040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466040#issuecomment-3601086833
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is also discussed upstream here: https://github.com/hyprwm/Hyprland/discussions/12306
So far I could only get correct version numbers when running `hyprland --version` while `hyprctl -j version` still returned `unknown` values, instead of version numbers.
So pyprland would not work until upstream hyprland comes with a fix,

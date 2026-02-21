From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.19.1 -> 2.20.0; gogdl: 1.2.0 -> 1.2.1; heroic-unwrapped.legendary: 0.20.39 -> 0.20.41
Date: Sat, 21 Feb 2026 12:43:02 +0000
Message-ID: <492615.c3938725048@nixpkgs.nixlore.dev>
In-Reply-To: <492615@nixpkgs.nixlore.dev>
References: <492615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492615#issuecomment-3938725048
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `legendary-gl` is used by `rare` (though the latest version, which isn't in nixpkgs yet, uses its own legendary fork).
Meanwhile, `heroic` uses the version defined in `pkgs/by-name/he/heroic-unwrapped/legendary.nix`

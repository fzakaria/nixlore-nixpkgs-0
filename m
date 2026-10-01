From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 11.0 -> 12.0
Date: Thu, 01 Oct 2026 08:23:45 +0000
Message-ID: <568778.rc4153315661@nixpkgs.nixlore.dev>
In-Reply-To: <568778.patch.465e62e6d08e@nixpkgs.nixlore.dev>
References: <568778@nixpkgs.nixlore.dev> <568778.patch.465e62e6d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568778#discussion_r4153315661
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
> @@ -11,38 +10,29 @@
> [...]
> -      hash = "sha256-Y+GG8UINWXh7eTXEweM42oPY8ByP4DQYgTjSLukz4I4=";
> -    })
> -  ];
> -
> -  patchFlags = [
> -    "-p1"
> -    "-F3"
> -  ];

It's already included in this new version

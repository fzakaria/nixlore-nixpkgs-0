From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove bower
Date: Fri, 19 Sep 2025 19:04:42 +0000
Message-ID: <443594.rc2364185587@nixpkgs.nixlore.dev>
In-Reply-To: <443594.patch.a71bf6cd30a7@nixpkgs.nixlore.dev>
References: <443594@nixpkgs.nixlore.dev> <443594.patch.a71bf6cd30a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443594#discussion_r2364185587
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2786,33 +2786,6 @@
> [...]
> -    "index.html#ex-buildBowerComponentsDefaultNix"
> -  ],
> -  "ssec-bower2nix-troubleshooting": [
> -    "index.html#ssec-bower2nix-troubleshooting"
> -  ],
> -  "enocache-errors-from-buildbowercomponents": [
> -    "index.html#enocache-errors-from-buildbowercomponents"
> -  ],

These headings need to redirect some place. e.g. release notes.

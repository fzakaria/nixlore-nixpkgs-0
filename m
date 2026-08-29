From: "lajp" <lajp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonscraper: init at 1.5.13
Date: Sat, 29 Aug 2026 12:30:23 +0000
Message-ID: <556971.rc3886589202@nixpkgs.nixlore.dev>
In-Reply-To: <556971.rc3876018139@nixpkgs.nixlore.dev>
References: <556971@nixpkgs.nixlore.dev> <556971.rc3876018139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556971#discussion_r3886589202
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonscraper/package.nix b/pkgs/by-name/mo/moonscraper/package.nix

Found out that installing the `.so`s wasn't required after setting `--argv0`

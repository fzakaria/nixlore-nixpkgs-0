From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clevercsv: use chardet 5, mark python3Packages.clevercsv broken with chardet 6
Date: Tue, 17 Nov 2026 06:21:55 +0000
Message-ID: <589206.c6940511276@nixpkgs.nixlore.dev>
In-Reply-To: <589206@nixpkgs.nixlore.dev>
References: <589206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589206#issuecomment-6940511276
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should also add `pkgs/by-name/cl/cleversv/package.nix`, in which you can use `python3Packages.overrideScope` to set the correct version of chardet.

Done, thank you!

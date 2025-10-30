From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 15:05:23 +0000
Message-ID: <451380.rc2478473808@nixpkgs.nixlore.dev>
In-Reply-To: <451380.r3400137849@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.r3400137849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2478473808
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
> @@ -1,44 +0,0 @@
> -{

dropping this needs an entry in `pkgs/top-level/python-aliases.nix`

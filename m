From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] readline, readline70: enable structuredAttrs, modernize
Date: Wed, 26 Aug 2026 00:03:35 +0000
Message-ID: <551965.rc3858566020@nixpkgs.nixlore.dev>
In-Reply-To: <551965.rc3858079801@nixpkgs.nixlore.dev>
References: <551965@nixpkgs.nixlore.dev> <551965.rc3858079801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551965#discussion_r3858566020
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix

Well, this package is in use by exactly one package, so I think even the default cleanup was mostly wasted effort :)

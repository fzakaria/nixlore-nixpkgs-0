From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Don't use ld.gold for powerpc64 cross
Date: Sun, 14 Sep 2025 21:10:47 +0000
Message-ID: <441709.c3289902014@nixpkgs.nixlore.dev>
In-Reply-To: <441709@nixpkgs.nixlore.dev>
References: <441709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441709#issuecomment-3289902014
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mold is only used for the devshell in the nix repo so far.

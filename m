From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: 0.11.0 -> 0.13.0
Date: Sun, 21 Sep 2025 16:07:55 +0000
Message-ID: <445003.c3316090096@nixpkgs.nixlore.dev>
In-Reply-To: <445003@nixpkgs.nixlore.dev>
References: <445003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445003#issuecomment-3316090096
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM
Tested on NixOS: `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'`

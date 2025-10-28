From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.6.18 -> 3.7.6
Date: Tue, 28 Oct 2025 05:02:24 +0000
Message-ID: <456356.rc2467919187@nixpkgs.nixlore.dev>
In-Reply-To: <456356.patch.b99f95e15865@nixpkgs.nixlore.dev>
References: <456356@nixpkgs.nixlore.dev> <456356.patch.b99f95e15865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456356#discussion_r2467919187
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix

Please also update [update.nix](https://github.com/dshatz/nixpkgs/blob/5cfa8b92558acef9c601572f40752554e93d24ee/pkgs/by-name/hm/hmcl/update.nix#L30), replace `release-` with `v-`.

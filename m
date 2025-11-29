From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarchiver: use xz and zstd from nixpkgs in env path instead of use it from host
Date: Sat, 29 Nov 2025 11:56:13 +0000
Message-ID: <465976.rc2572978526@nixpkgs.nixlore.dev>
In-Reply-To: <465976.patch.aa84102fcddc@nixpkgs.nixlore.dev>
References: <465976@nixpkgs.nixlore.dev> <465976.patch.aa84102fcddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465976#discussion_r2572978526
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xarchiver/package.nix b/pkgs/by-name/xa/xarchiver/package.nix

We can actually find the list here: https://github.com/ib/xarchiver/blob/1920b7570b591e81873ae59838511c12f8ffd914/src/main.c#L129

(You can add the link as a comment to)

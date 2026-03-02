From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dissect-btrfs: 1.9 -> 1.10
Date: Mon, 02 Mar 2026 21:38:14 +0000
Message-ID: <495104.rc2874787282@nixpkgs.nixlore.dev>
In-Reply-To: <495104.patch.c920f32ddf0c@nixpkgs.nixlore.dev>
References: <495104@nixpkgs.nixlore.dev> <495104.patch.c920f32ddf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495104#discussion_r2874787282
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dissect-btrfs/default.nix b/pkgs/development/python-modules/dissect-btrfs/default.nix

Only `"backports.zstd; python_version < '3.14'"`

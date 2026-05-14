From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_4: 2.4.1 -> 2.4.2; zfs_2_3: 2.3.6 -> 2.3.7; nixosTests.zfs: fix and test with systemd stage 1
Date: Thu, 14 May 2026 01:43:26 +0000
Message-ID: <519944.rc3238535220@nixpkgs.nixlore.dev>
In-Reply-To: <519944.rc3238468686@nixpkgs.nixlore.dev>
References: <519944@nixpkgs.nixlore.dev> <519944.rc3238468686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519944#discussion_r3238535220
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix

The patch doesn’t apply on the older version, so it needs to be done separately, else need some elaborate verbose version check.

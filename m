From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] robloxapid: init at 0.0.16
Date: Mon, 17 Nov 2025 07:52:00 +0000
Message-ID: <462157.rc2533042864@nixpkgs.nixlore.dev>
In-Reply-To: <462157.patch.dded550a4a35@nixpkgs.nixlore.dev>
References: <462157@nixpkgs.nixlore.dev> <462157.patch.dded550a4a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462157#discussion_r2533042864
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/robloxapid.nix b/nixos/tests/robloxapid.nix
> @@ -0,0 +1,48 @@
> +{ pkgs, ... }:

Reminder to register this to `all-tests.nix`

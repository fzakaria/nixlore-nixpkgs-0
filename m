From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] NixOS/plasma6: Modularize various services, avoid "with" & mixed use of "lib." / "inherits"
Date: Tue, 23 Jun 2026 09:24:59 +0000
Message-ID: <534124.rc3458543701@nixpkgs.nixlore.dev>
In-Reply-To: <534124.patch.a2f1b677a9a1@nixpkgs.nixlore.dev>
References: <534124@nixpkgs.nixlore.dev> <534124.patch.a2f1b677a9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534124#discussion_r3458543701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix

The `nixos/plasma6: modularize various services & add kwallet unlock with … ` commit is to big, I can't follow it at all. We need to do that in smaller pieces.

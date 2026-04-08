From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 11:54:54 +0000
Message-ID: <507676.rc3051133386@nixpkgs.nixlore.dev>
In-Reply-To: <507676.patch.7222e2bf6867@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.patch.7222e2bf6867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051133386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix

These assertions are not about etc activation and could be moved.

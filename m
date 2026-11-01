From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: fix darwin builds and unbreak (1/4)
Date: Sun, 01 Nov 2026 23:13:57 +0000
Message-ID: <581955.rc4437763354@nixpkgs.nixlore.dev>
In-Reply-To: <581955.rc4437717573@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev> <581955.rc4437717573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955#discussion_r4437763354
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix

Allowing local networking and enabling tests works fine for x86_64-linux and aarch64-darwin

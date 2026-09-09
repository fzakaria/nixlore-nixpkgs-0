From: "mcminnra" <mcminnra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Wed, 09 Sep 2026 21:11:42 +0000
Message-ID: <547255.rc3973063156@nixpkgs.nixlore.dev>
In-Reply-To: <547255.rc3972300265@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.rc3972300265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r3973063156
X-GitHub-Login: mcminnra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix

Ya know. I've been declaring `jagex` in homebrew via nix home-manager for darwin anyways.

Let me go see how obtuse unpacking the `.dmg` to do it properly in nixpkgs is.

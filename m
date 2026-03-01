From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 21:53:48 +0000
Message-ID: <495618.rc2869857844@nixpkgs.nixlore.dev>
In-Reply-To: <495618.patch.b088f496315d@nixpkgs.nixlore.dev>
References: <495618@nixpkgs.nixlore.dev> <495618.patch.b088f496315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495618#discussion_r2869857844
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/chronicler/default.nix b/pkgs/applications/editors/chronicler/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv

It seems that you are using the old one of our previous formatting convention. Can you  To apply run `nixfmt-tree`?

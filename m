From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin-desktop: init at 0.1.3
Date: Sat, 04 Oct 2025 03:47:44 +0000
Message-ID: <448422.rc2403712563@nixpkgs.nixlore.dev>
In-Reply-To: <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev> <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422#discussion_r2403712563
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,131 @@
> +{ lib,

Please ensure the file is formatted using the (not so) new nixfmt-rfc-style

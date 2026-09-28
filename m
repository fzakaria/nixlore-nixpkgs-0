From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enroll: init at 1.2.8
Date: Mon, 28 Sep 2026 11:51:50 +0000
Message-ID: <567818.rc4121811265@nixpkgs.nixlore.dev>
In-Reply-To: <567818.rc4121480099@nixpkgs.nixlore.dev>
References: <567818@nixpkgs.nixlore.dev> <567818.rc4121480099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567818#discussion_r4121811265
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enroll/package.nix b/pkgs/by-name/en/enroll/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  rustPlatform,
> +  fetchFromGitHub,
> +  libcosmicAppHook,
> +  lib,
> +  ...

Thanks, too used to doing that in my dotfiles :)

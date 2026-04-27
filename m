From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 23.0.0-unstable-2026-04-19 -> 23.0.0-unstable-2026-05-03
Date: Mon, 27 Apr 2026 13:59:39 +0000
Message-ID: <513861.rc3147833438@nixpkgs.nixlore.dev>
In-Reply-To: <513861.rc3146374190@nixpkgs.nixlore.dev>
References: <513861@nixpkgs.nixlore.dev> <513861.rc3146374190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513861#discussion_r3147833438
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -28,9 +28,9 @@ let
>      "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
>      "22.1.2".officialRelease.sha256 = "sha256-z6YcxgDd3F3JwfU5Y/wMw5MK+ZPISI3KLwHwUaraTuw=";
>      "23.0.0-git".gitRelease = {
> -      rev = "1b2ccf9c6c79d6e57ba6f0a4cf8a3bd1075edebb";
> -      rev-version = "23.0.0-unstable-2026-04-19";
> -      sha256 = "sha256-GLGH/FIwyEf48tRcEAnbs7SZceOexYbZH8hHA34hPIE=";
> +      rev = "09306f776fc04272e3ef8a5fdb09b06a84713ffd";
> +      rev-version = "23.0.0-unstable-2026-04-2626";

Must've duplicated it by accident with vim.

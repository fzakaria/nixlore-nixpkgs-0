From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Mon, 09 Nov 2026 00:02:29 +0000
Message-ID: <575786.rc4508368713@nixpkgs.nixlore.dev>
In-Reply-To: <575786.patch.28982f649337@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev> <575786.patch.28982f649337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#discussion_r4508368713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
> @@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    dependencies = [
> -    anthropic
> +    anthropic_1

No.

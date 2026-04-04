From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8548 -> 8667
Date: Sat, 04 Apr 2026 11:22:57 +0000
Message-ID: <506117.rc3035477550@nixpkgs.nixlore.dev>
In-Reply-To: <506117.patch.31b2fc17c92e@nixpkgs.nixlore.dev>
References: <506117@nixpkgs.nixlore.dev> <506117.patch.31b2fc17c92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506117#discussion_r3035477550
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -78,7 +78,7 @@ let
>  in
>  effectiveStdenv.mkDerivation (finalAttrs: {
>    pname = "llama-cpp";
> -  version = "8548";
> +  version = "8639";

b8661 is out
https://github.com/ggml-org/llama.cpp/releases/tag/b8661

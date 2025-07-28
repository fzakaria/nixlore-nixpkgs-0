From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Mon, 28 Jul 2025 23:26:52 +0000
Message-ID: <429117.rc2238022178@nixpkgs.nixlore.dev>
In-Reply-To: <429117.patch.5f2dd6539df6@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev> <429117.patch.5f2dd6539df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#discussion_r2238022178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -138,8 +139,8 @@ let
>      src = fetchFromGitHub {
>        owner = "vllm-project";
>        repo = "flash-attention";
> -      rev = "8798f27777fb57f447070301bf33a9f9c607f491";
> -      hash = "sha256-UTUvATGN1NU/Bc8qo078q6bEgILLmlrjL7Yk2iAJhg4=";
> +      rev = "1c2624e53c078854e0637ee566c72fe2107e75f4";
> +      hash = "";

Same.

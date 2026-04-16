From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.huggingface-hub: 1.9.0 -> 1.10.1
Date: Thu, 16 Apr 2026 22:54:53 +0000
Message-ID: <508419.rc3096844325@nixpkgs.nixlore.dev>
In-Reply-To: <508419.patch.214251f348d5@nixpkgs.nixlore.dev>
References: <508419@nixpkgs.nixlore.dev> <508419.patch.214251f348d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508419#discussion_r3096844325
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -54,14 +54,14 @@ in
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "unsloth";
> -  version = "2026.4.1";
> +  version = "2026.4.5";
>    pyproject = true;
>  
>    # Tags on the GitHub repo don't match

Thus the changelog link is broken?

From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.82.2 -> 0.83.1
Date: Thu, 05 Nov 2026 01:26:11 +0000
Message-ID: <567324.rc4475485174@nixpkgs.nixlore.dev>
In-Reply-To: <567324.patch.93b753e89d0f@nixpkgs.nixlore.dev>
References: <567324@nixpkgs.nixlore.dev> <567324.patch.93b753e89d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567324#discussion_r4475485174
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -31,29 +35,31 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dosbox-staging";
> -  version = "0.82.2";
> -  shortRev = "f8c24f8";
> +  version = "0.83.0";
> +  shortRev = "7b40053";

```suggestion
  version = "0.83.1";
  shortRev = "15cff04";
```

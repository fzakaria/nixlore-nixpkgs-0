From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 4.163 -> 4.167
Date: Sat, 27 Dec 2025 22:03:26 +0000
Message-ID: <474399.rc2649347638@nixpkgs.nixlore.dev>
In-Reply-To: <474399.patch.afcca14776f2@nixpkgs.nixlore.dev>
References: <474399@nixpkgs.nixlore.dev> <474399.patch.afcca14776f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474399#discussion_r2649347638
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svtplay-dl/package.nix b/pkgs/by-name/sv/svtplay-dl/package.nix
> @@ -35,7 +35,7 @@ buildPythonApplication {
>      owner = "spaam";
>      repo = "svtplay-dl";
>      rev = version;
> -    hash = "sha256-2Qge6jmmymIBPWVwaY43h/njlqGzQWPD718gsaIAYx0=";
> +    hash = "sha256-s7pAj+OKgeQT35QobfrIk4VPSYurIMXfAvHFR3KWzmY=";

```suggestion
    hash = "sha256-iQMH5IMMv8pYb/iXZvBRLVqhbxkihYFayygnmUJhQJk=";
```

This would be the correct hash

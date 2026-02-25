From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.53.0 -> 0.51.2
Date: Wed, 25 Feb 2026 15:42:16 +0000
Message-ID: <494027.rc2853814134@nixpkgs.nixlore.dev>
In-Reply-To: <494027.patch.4b69e5b10279@nixpkgs.nixlore.dev>
References: <494027@nixpkgs.nixlore.dev> <494027.patch.4b69e5b10279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494027#discussion_r2853814134
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -10,17 +10,17 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "pyrefly";
> -  version = "0.53.0";
> +  version = "0.51.2";

```diff
-  version = "0.53.0";
+  version = "0.54.0";
```

From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: 1.21.5 -> 1.25.0, add update script
Date: Tue, 24 Mar 2026 07:53:54 +0000
Message-ID: <502915.rc2979687535@nixpkgs.nixlore.dev>
In-Reply-To: <502915.patch.6b830ce0b01d@nixpkgs.nixlore.dev>
References: <502915@nixpkgs.nixlore.dev> <502915.patch.6b830ce0b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502915#discussion_r2979687535
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
> @@ -14,13 +15,13 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "cliamp";
> -  version = "1.21.5";
> +  version = "1.24.2";

Version [1.25.0](url) was recently release 🎉 

```suggestion
  version = "1.25.0";
```

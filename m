From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Wed, 14 Jan 2026 02:43:43 +0000
Message-ID: <478865.rc2688737472@nixpkgs.nixlore.dev>
In-Reply-To: <478865.patch.c73a67fbd468@nixpkgs.nixlore.dev>
References: <478865@nixpkgs.nixlore.dev> <478865.patch.c73a67fbd468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478865#discussion_r2688737472
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twinejs/package.nix b/pkgs/by-name/tw/twinejs/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  downloadsByArch =
> +    {
> +      "x86_64-linux" = {
> +        filename = "Linux-x64";
> +        hash = "sha256-HcpVOcQ/lWTLeAgTF+1xPj41HO+wC4au8SEJGC0Nm1Q=";
> +      };
> +      "aarch64-linux" = {
> +

```suggestion
```

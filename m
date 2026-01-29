From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: 0-unstable-2026-01-09 -> 0-unstable-2026-01-17
Date: Thu, 29 Jan 2026 17:25:09 +0000
Message-ID: <483718.rc2742735259@nixpkgs.nixlore.dev>
In-Reply-To: <483718.patch.6dae489d0864@nixpkgs.nixlore.dev>
References: <483718@nixpkgs.nixlore.dev> <483718.patch.6dae489d0864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483718#discussion_r2742735259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -28,14 +28,14 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "wezterm";
> -  version = "0-unstable-2026-01-09";
> +  version = "0-unstable-2026-01-02";

```suggestion
  version = "0-unstable-2026-01-17";
```

From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwmenu: init at 0.3.0
Date: Fri, 26 Sep 2025 18:36:37 +0000
Message-ID: <445414.rc2383187828@nixpkgs.nixlore.dev>
In-Reply-To: <445414.patch.ba2472457b0b@nixpkgs.nixlore.dev>
References: <445414@nixpkgs.nixlore.dev> <445414.patch.ba2472457b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445414#discussion_r2383187828
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwmenu/package.nix b/pkgs/by-name/pw/pwmenu/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-Q02kOMC6oQ3fNyDWW9ztLgMs3wR4cA53/wmkbecTr/o=";
> +  };
> +
> +  cargoHash = "sha256-jX4D4Xv2WYTcWnYO2cNsu7L9ppIw//Tkxl+Y7tflk+A=";
> +
> +  nativeBuildInputs = [
> +    clang

```suggestion

```

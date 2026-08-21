From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Fri, 21 Aug 2026 18:46:28 +0000
Message-ID: <552415.rc3832817412@nixpkgs.nixlore.dev>
In-Reply-To: <552415.rc3832303703@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.rc3832303703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3832817412
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  cargoHash = "sha256-quZW6jkGzvRHNgkJQS4entJyXeYftBOV89hKaFfQCDw=";
> +
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper

done :3

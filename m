From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sun, 26 Oct 2025 01:30:47 +0000
Message-ID: <455683.rc2463151558@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2463151558
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +          Categories=Game;
> +        \" > \$HOME/.local/share/applications/cubyz.desktop
> +      "
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/PixelGuys/Cubyz";
> +    description = "Voxel sandbox game with a large render distance, procedurally generated content and some cool graphical effects.";

```suggestion
    description = "Voxel sandbox game with a large render distance, procedurally generated content and some cool graphical effects";
```

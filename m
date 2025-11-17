From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 13:09:49 +0000
Message-ID: <462560.rc2534009703@nixpkgs.nixlore.dev>
In-Reply-To: <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534009703
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +
> +  meta = {
> +    description = "One-stop platform for finding, following and watching anime";
> +    homepage = "https://github.com/open-ani/animeko";
> +    mainProgram = "Ani";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      #emaryn     # Seems he / she is no longer in maintainer list. Keeping this as a commment to give a credit :)

```suggestion
```
no need

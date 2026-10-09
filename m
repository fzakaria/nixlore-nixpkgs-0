From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.blt: init at 2.5.3
Date: Fri, 09 Oct 2026 10:30:27 +0000
Message-ID: <567657.rc4229152248@nixpkgs.nixlore.dev>
In-Reply-To: <567657.rc4120760350@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev> <567657.rc4120760350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657#discussion_r4229152248
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://sourceforge.net/projects/wize/";
> +    description = "BLT for Tcl/Tk with patches from Debian";
> +    license = lib.licenses.tcltk;
> +    platforms = lib.platforms.unix;
> +  };

Sure thing, why not :laughing:

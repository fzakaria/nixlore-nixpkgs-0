From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 22 Jul 2026 14:06:31 +0000
Message-ID: <544393.rc3630889907@nixpkgs.nixlore.dev>
In-Reply-To: <544393.r4755190969@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.r4755190969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3630889907
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    description = "Headless game streaming server for Moonlight clients";
> +    homepage = "https://github.com/hgaiser/moonshine";
> +    license = lib.licenses.bsd2;
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "moonshine";
> +    maintainers = [ lib.maintainers.lunitur ];
> +  };
> +}

```suggestion
})
```

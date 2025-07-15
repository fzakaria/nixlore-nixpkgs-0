From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 64tass: init at 1.60.3243
Date: Tue, 15 Jul 2025 06:29:05 +0000
Message-ID: <425210.rc2206520346@nixpkgs.nixlore.dev>
In-Reply-To: <425210.patch.2e5f32fc6326@nixpkgs.nixlore.dev>
References: <425210@nixpkgs.nixlore.dev> <425210.patch.2e5f32fc6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425210#discussion_r2206520346
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/64/64tass/package.nix b/pkgs/by-name/64/64tass/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = {
> +    homepage = "https://tass64.sourceforge.net/";
> +    description = "multi pass optimizing macro assembler for the 65xx series of processors";
> +    license = lib.licenses.gpl2;
> +    maintainers = [ lib.maintainers.matthewcroughan ];
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
})
```

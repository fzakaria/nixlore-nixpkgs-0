From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatchet: init at 0.6.0
Date: Wed, 16 Jul 2025 09:12:46 +0000
Message-ID: <425716.rc2209759142@nixpkgs.nixlore.dev>
In-Reply-To: <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
References: <425716@nixpkgs.nixlore.dev> <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425716#discussion_r2209759142
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatchet/package.nix b/pkgs/by-name/ha/hatchet/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/simagix/hatchet";
> +    description = "MongoDB JSON Log Analyzer";
> +    maintainers = with lib.maintainers; [ aduh95 ];
> +    license = lib.licenses.asl20;
> +    mainProgram = "hatchet";
> +  };
> +}

```suggestion
})
```

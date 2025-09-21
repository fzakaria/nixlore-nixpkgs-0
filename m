From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huestacean: init at 2.6
Date: Sun, 21 Sep 2025 10:37:46 +0000
Message-ID: <441017.rc2366168507@nixpkgs.nixlore.dev>
In-Reply-To: <441017.patch.1572ba0f6d59@nixpkgs.nixlore.dev>
References: <441017@nixpkgs.nixlore.dev> <441017.patch.1572ba0f6d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441017#discussion_r2366168507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huestacean/package.nix b/pkgs/by-name/hu/huestacean/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    homepage = "https://huestacean.com/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      averdow
> +    ];
> +    mainProgram = "huestacean";
> +  };
> +

```suggestion
```

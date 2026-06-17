From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-bin: init at 2.3.0
Date: Wed, 17 Jun 2026 19:42:21 +0000
Message-ID: <532419.rc3430980220@nixpkgs.nixlore.dev>
In-Reply-To: <532419.patch.85b3b9e4f7fa@nixpkgs.nixlore.dev>
References: <532419@nixpkgs.nixlore.dev> <532419.patch.85b3b9e4f7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532419#discussion_r3430980220
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-bin/package.nix b/pkgs/by-name/ze/zennotes-bin/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  meta = {
> +    description = "ZenNotes is a keyboard-first Markdown notes app with a shared product core and multiple runtimes";
> +    homepage = "https://github.com/ZenNotes/zennotes";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ wetrustinprize ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +}

```suggestion
})
```

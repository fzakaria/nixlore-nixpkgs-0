From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 18:45:01 +0000
Message-ID: <530494.rc3423191319@nixpkgs.nixlore.dev>
In-Reply-To: <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3423191319
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flintc/package.nix b/pkgs/by-name/fl/flintc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "Flint programming language compiler and language server";
> +    homepage = "https://github.com/flint-lang/flintc";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ zweiler1 ];
> +    mainProgram = "flintc";
> +  };
> +}

```suggestion
})
```

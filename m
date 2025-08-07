From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Thu, 07 Aug 2025 04:16:15 +0000
Message-ID: <431563.rc2258983246@nixpkgs.nixlore.dev>
In-Reply-To: <431563.patch.eb35de5aa898@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.patch.eb35de5aa898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2258983246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igs-client/package.nix b/pkgs/by-name/ig/igs-client/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    homepage = "https://github.com/maksimKorzh/igs-client";
> +    license = lib.licenses.free;
> +    maintainers = with lib.maintainers; [
> +      dvn0
> +    ];
> +    mainProgram = "igs-client";
> +  };
> +}

```suggestion
})
```

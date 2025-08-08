From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bork: init at 0.4.0-unstable-2025-04-18
Date: Fri, 08 Aug 2025 04:33:09 +0000
Message-ID: <431913.rc2261909499@nixpkgs.nixlore.dev>
In-Reply-To: <431913.patch.8edab4fd19cc@nixpkgs.nixlore.dev>
References: <431913@nixpkgs.nixlore.dev> <431913.patch.8edab4fd19cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431913#discussion_r2261909499
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bork/package.nix b/pkgs/by-name/bo/bork/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    homepage = "https://github.com/kristoff-it/bork";
> +    changelog = "https://github.com/kristoff-it/bork/compare/0.4.0...master";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jonhermansen ];
> +    platforms = platforms.unix;
> +    mainProgram = "bork";
> +  };
> +}

```suggestion
})
```

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatus-cli: init at 1.0.0
Date: Wed, 26 Nov 2025 13:51:24 +0000
Message-ID: <465193.rc2565093222@nixpkgs.nixlore.dev>
In-Reply-To: <465193.patch.f24c50f608ca@nixpkgs.nixlore.dev>
References: <465193@nixpkgs.nixlore.dev> <465193.patch.f24c50f608ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465193#discussion_r2565093222
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gatus-cli/package.nix b/pkgs/by-name/ga/gatus-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    description = "Client for Gatus";
> +    homepage = "https://github.com/TwiN/gatus-cli";
> +    changelog = "https://github.com/TwiN/gatus-cli/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.giorgiga ];
> +    mainProgram = "gatus-cli";
> +  };
> +

```suggestion
```

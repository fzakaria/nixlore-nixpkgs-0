From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorn-cli: init at 1.3.30
Date: Mon, 10 Nov 2025 05:00:50 +0000
Message-ID: <458569.rc2508718920@nixpkgs.nixlore.dev>
In-Reply-To: <458569.patch.0304c5f4223c@nixpkgs.nixlore.dev>
References: <458569@nixpkgs.nixlore.dev> <458569.patch.0304c5f4223c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458569#discussion_r2508718920
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    description = "CLI for submitting solutions to the Popcorn Discord Bot";
> +    homepage = "https://github.com/gpu-mode/popcorn-cli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ethanthoma ];
> +    mainProgram = "popcorn-cli";
> +  };
> +}

```suggestion
})
```

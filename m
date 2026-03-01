From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedump: init at 1.10.0
Date: Sun, 01 Mar 2026 03:47:15 +0000
Message-ID: <450085.rc2868346373@nixpkgs.nixlore.dev>
In-Reply-To: <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
References: <450085@nixpkgs.nixlore.dev> <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450085#discussion_r2868346373
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedump/package.nix b/pkgs/by-name/on/onedump/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    '';
> +    homepage = "https://github.com/liweiyi88/onedump";
> +    changelog = "https://github.com/liweiyi88/onedump/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ htuscher ];
> +    mainProgram = "onedump";
> +  };
> +}

```suggestion
})
```

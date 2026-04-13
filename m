From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gepa: init at 0.1.1
Date: Mon, 13 Apr 2026 19:07:28 +0000
Message-ID: <509670.rc3075205395@nixpkgs.nixlore.dev>
In-Reply-To: <509670.patch.0fb4b498a8e1@nixpkgs.nixlore.dev>
References: <509670@nixpkgs.nixlore.dev> <509670.patch.0fb4b498a8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509670#discussion_r3075205395
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gepa/default.nix b/pkgs/development/python-modules/gepa/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  meta = {
> +    description = "Framework for optimizing any system with textual parameters against any evaluation metric";
> +    homepage = "https://gepa-ai.github.io/gepa/";
> +    changelog = "https://github.com/gepa-ai/gepa/releases/tag/v0.1.1";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ tim-tx ];
> +  };
> +}

```suggestion
})
```

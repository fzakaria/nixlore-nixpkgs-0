From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.selfies: init at 2.2.0
Date: Tue, 01 Sep 2026 13:38:43 +0000
Message-ID: <558766.rc3904670648@nixpkgs.nixlore.dev>
In-Reply-To: <558766.patch.3e8bce5d5829@nixpkgs.nixlore.dev>
References: <558766@nixpkgs.nixlore.dev> <558766.patch.3e8bce5d5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558766#discussion_r3904670648
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selfies/default.nix b/pkgs/development/python-modules/selfies/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Robust representation of semantically constrained graphs, in particular for molecules in chemistry";
> +    homepage = "https://github.com/the-matter-lab/selfies";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ chemonke ];
> +  };
> +}

```suggestion
})
```

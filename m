From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-enum: init at 0.9.1
Date: Sun, 05 Oct 2025 13:13:50 +0000
Message-ID: <444938.rc2404479821@nixpkgs.nixlore.dev>
In-Reply-To: <444938.patch.44a20050c310@nixpkgs.nixlore.dev>
References: <444938@nixpkgs.nixlore.dev> <444938.patch.44a20050c310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444938#discussion_r2404479821
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-enum/package.nix b/pkgs/by-name/go/go-enum/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-1eAMCr7GeXwzHS1E9Udp0l2eMOiihhm7aAOQEyKNQa8=";
> +  };
> +
> +  vendorHash = "sha256-AlJzwJtQaJNqulw9alltwSw8gVEBx58cejlkgXYuOAI=";
> +
> +  meta = {
> +    description = "An enum generator for go";

```suggestion
    description = "Eum generator for go";
```

From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Fri, 26 Sep 2025 19:40:51 +0000
Message-ID: <444393.rc2383334503@nixpkgs.nixlore.dev>
In-Reply-To: <444393.rc2372045560@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.rc2372045560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2383334503
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +    "lib"
> +  ];
> +
> +  meta = {
> +    description = "Lely core libraries";

I updated the PR accordingly in 7dbbd19db293c9736f93f54d9e747d72d0ea8cdc.

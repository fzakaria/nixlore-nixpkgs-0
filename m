From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbvis: init at 0.3.2
Date: Mon, 21 Jul 2025 10:03:38 +0000
Message-ID: <426398.rc2218713454@nixpkgs.nixlore.dev>
In-Reply-To: <426398.patch.cc31439edcb8@nixpkgs.nixlore.dev>
References: <426398@nixpkgs.nixlore.dev> <426398.patch.cc31439edcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426398#discussion_r2218713454
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbvis/package.nix b/pkgs/by-name/or/orbvis/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "wojciech-graj";
> +    repo = "orbvis";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-kPbRhm+HymY6DuR4JgE6qTTYKGIqVxvwxtveu7dOOO0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc

```suggestion
```

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/dev-environments: add starter guide for dev environments
Date: Tue, 11 Aug 2026 06:32:20 +0000
Message-ID: <543258.rc3755728454@nixpkgs.nixlore.dev>
In-Reply-To: <543258.patch.47404376cf29@nixpkgs.nixlore.dev>
References: <543258@nixpkgs.nixlore.dev> <543258.patch.47404376cf29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543258#discussion_r3755728454
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/getting-started/dev-environments.md b/doc/getting-started/dev-environments.md
> @@ -0,0 +1,49 @@
> [...]
> +nix-shell
> +```
> +
> +This activates your `shell.nix` and you should see:
> +
> +```sh
> +unpacking 'https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz' into the Git cache...
> +Welcome in your nix shell

"Welcome in my nix shell" (above) != "Welcome in your nix shell" (here). Maybe change to "Welcome to Nix shell"?

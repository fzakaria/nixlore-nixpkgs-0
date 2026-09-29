From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Tue, 29 Sep 2026 12:00:40 +0000
Message-ID: <567803.rc4133156996@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4123829618@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4123829618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4133156996
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,561 +1,45 @@
> [...]
> +### Live preview
> 
> -   ```ShellSession
> -   $ cd doc
> -   $ echo "use nix" > .envrc
> -   $ direnv allow
> -   ```
> +Run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual.

Added `Within the developer environment...` to the beginning of the sentence.  I think your sugggestion makes it more clear! 🙂

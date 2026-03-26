From: "twaldecker" <twaldecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-grotesk: init at 2.0.0
Date: Thu, 26 Mar 2026 16:09:57 +0000
Message-ID: <496845.rc2996087473@nixpkgs.nixlore.dev>
In-Reply-To: <496845.patch.64714414e410@nixpkgs.nixlore.dev>
References: <496845@nixpkgs.nixlore.dev> <496845.patch.64714414e410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496845#discussion_r2996087473
X-GitHub-Login: twaldecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -34,7 +34,7 @@
>     If `github` begins with a numeral, `handle` should be prefixed with an underscore.
>     ```nix
>     _1example = {
> -     github = "1example";
> +   github = "1example";

Remove these changes

From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-typeracer: 2.1.3 -> 2.1.5
Date: Sat, 15 Nov 2025 01:00:31 +0000
Message-ID: <434238.rc2529348757@nixpkgs.nixlore.dev>
In-Reply-To: <434238.patch.4df2ede0b337@nixpkgs.nixlore.dev>
References: <434238@nixpkgs.nixlore.dev> <434238.patch.4df2ede0b337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434238#discussion_r2529348757
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-typeracer/package.nix b/pkgs/by-name/te/terminal-typeracer/package.nix
> @@ -4,29 +4,29 @@
> [...]
> -  cargoHash = "sha256-WYqbG0iSVvnRLCy5Qs4wr72LjQ6uPgskVWP62Af0RQ8=";
> +  cargoHash = "sha256-PECQ6KoHLPgUosC7gxniIoLHA5tWb0JfAUm93XFCcpk=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = [
> -    libgit2
> +    #libgit2

same here

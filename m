From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: init typos check
Date: Tue, 10 Feb 2026 22:57:30 +0000
Message-ID: <455924.rc2790684605@nixpkgs.nixlore.dev>
In-Reply-To: <455924.patch.3768e9fb93e9@nixpkgs.nixlore.dev>
References: <455924@nixpkgs.nixlore.dev> <455924.patch.3768e9fb93e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455924#discussion_r2790684605
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -961,7 +961,7 @@ rec {
>      ## `lib.strings.stringAsChars` usage example
>  
>      ```nix
> -    stringAsChars (x: if x == "a" then "i" else x) "nax"
> +    stringAsChars (x: if x == "h" then "n" else x) "hix"

Renamed because of typos error

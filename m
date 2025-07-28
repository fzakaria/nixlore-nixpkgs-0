From: "DominicWrege" <DominicWrege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 140.0.4-1 -> 141.0-1
Date: Mon, 28 Jul 2025 06:31:03 +0000
Message-ID: <428934.rc2234856954@nixpkgs.nixlore.dev>
In-Reply-To: <428934.rc2234161423@nixpkgs.nixlore.dev>
References: <428934@nixpkgs.nixlore.dev> <428934.rc2234161423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428934#discussion_r2234856954
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
> @@ -1,11 +1,11 @@
> [...]
> +    "rev": "141.0-1",
> +    "hash": "sha256-sgs/96soNX6kHWzXSZW0Hkh5lBoMffRMhlOa3BJoY6I="
>    },
>    "firefox": {
> -    "version": "140.0.4",
> -    "hash": "sha512-PefAhxuKRWg/XCJvs+keWX6Pie8VSyCLKlfE0+qfOctcaey9Xso7baaNN3VojSKJwTYMfREMZ7sb4c8m74zzbQ=="
> +    "version": "141.0",
> +    "hash": "sha256-gJgqhLt8pBpnrAczId6W904MJfKW0ZykMrEfwqM1Ncg="

Sure, but why exactly do we have two hashes and not just one?

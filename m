From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 14:23:48 +0000
Message-ID: <523179.rc3409681625@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4493042837@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4493042837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3409681625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
> @@ -51,7 +51,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      icalendar
>      jsonpath-ng
>      lxml
> -    mpd2
> +    python-mpd2

sort

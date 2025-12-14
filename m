From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cow: add homepage
Date: Sun, 14 Dec 2025 14:07:33 +0000
Message-ID: <470479.rc2617148905@nixpkgs.nixlore.dev>
In-Reply-To: <470479.rc2617121341@nixpkgs.nixlore.dev>
References: <470479@nixpkgs.nixlore.dev> <470479.rc2617121341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470479#discussion_r2617148905
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cow/default.nix b/pkgs/development/ocaml-modules/cow/default.nix
> @@ -36,6 +36,7 @@ buildDunePackage rec {
>        Markdown, to name but a few! This library provides OCaml combinators
>        for these web formats.
>      '';
> +    homepage = "https://mirage.github.io/ocaml-cow/";

But https://mirage.github.io/ocaml-cow/ barely has any information, the only one being https://mirage.github.io/ocaml-cow/cow/index.html, and still barely has any information...

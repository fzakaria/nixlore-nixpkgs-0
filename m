From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Tue, 30 Jun 2026 12:56:51 +0000
Message-ID: <537035.rc3498873897@nixpkgs.nixlore.dev>
In-Reply-To: <537035.rc3498777945@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev> <537035.rc3498777945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3498873897
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alcobar/default.nix b/pkgs/development/ocaml-modules/alcobar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pprint
> +    uucp
> +    uunf
> +  ];
> +  doCheck = true;
> +
> +  minimalOCamlVersion = "4.08";
> +  duneVersion = "3";

Ok :+1:

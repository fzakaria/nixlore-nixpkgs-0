From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyiceberg: 0.9.1 -> 0.10.0
Date: Thu, 11 Sep 2025 21:00:24 +0000
Message-ID: <442181.rc2342330848@nixpkgs.nixlore.dev>
In-Reply-To: <442181.rc2342311296@nixpkgs.nixlore.dev>
References: <442181@nixpkgs.nixlore.dev> <442181.rc2342311296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442181#discussion_r2342330848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
> @@ -170,10 +195,12 @@ buildPythonPackage rec {
> [...]
> +    google-cloud-bigquery
>      moto
>      mypy-boto3-glue
>      pandas
>      pyarrow
> +    pyiceberg-core
>      pyspark
>      pytest-lazy-fixture

Sure, done.

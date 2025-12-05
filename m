From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sagemaker-mlflow: 0.1.1 -> .0.2.0
Date: Fri, 05 Dec 2025 08:53:12 +0000
Message-ID: <467110.rc2591892816@nixpkgs.nixlore.dev>
In-Reply-To: <467110.rc2591026300@nixpkgs.nixlore.dev>
References: <467110@nixpkgs.nixlore.dev> <467110.rc2591026300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467110#discussion_r2591892816
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sagemaker-mlflow/default.nix b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
> @@ -17,21 +17,16 @@
>  
>  buildPythonPackage rec {
>    pname = "sagemaker-mlflow";
> -  version = "0.1.1";
> +  version = ".0.2.0";

Thanks. Opened https://github.com/NixOS/nixpkgs/pull/468038.

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] python3Packages.*: fix homepages
Date: Sun, 11 Oct 2026 00:58:26 +0000
Message-ID: <566979.rc4239787923@nixpkgs.nixlore.dev>
In-Reply-To: <566979.patch.1bdaaad86e55@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev> <566979.patch.1bdaaad86e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979#discussion_r4239787923
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docplex/default.nix b/pkgs/development/python-modules/docplex/default.nix
> @@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
>  
>    meta = {
>      description = "IBM Decision Optimization CPLEX Modeling for Python";
> -    homepage = "https://onboarding-oaas.docloud.ibmcloud.com/software/analytics/docloud/";
> +    homepage = "https://community.ibm.com/community/user/groups/community-home?communitykey=ab7de0fd-6f43-47a9-8261-33578a231bb7";

https://ibmdecisionoptimization.github.io/docplex-doc/

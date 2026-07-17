From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Fri, 17 Jul 2026 06:43:36 +0000
Message-ID: <542647.rc3600943119@nixpkgs.nixlore.dev>
In-Reply-To: <542647.patch.7cbc850a16e2@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.patch.7cbc850a16e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3600943119
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytanque/default.nix b/pkgs/development/python-modules/pytanque/default.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pythonOlder,

```suggestion

```
And this can go too

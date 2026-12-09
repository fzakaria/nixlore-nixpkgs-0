From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Wed, 09 Dec 2026 19:30:04 +0000
Message-ID: <584100.rc4862385418@nixpkgs.nixlore.dev>
In-Reply-To: <584100.rc4862216306@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.rc4862216306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4862385418
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209193004.XO2MjNJVQiSnFq9pO-1rrHLPh6KQ4tZyEjj7cKw4oDk@z>

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -21,14 +21,14 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "devpi-ldap";
> -  version = "2.1.1-unstable-2026-01-22";
> +  version = "2.1.1-unstable-2026-05-08";

Okay, last time I did this, which was about half a year ago, I was told unstable was the way to go :shrug:

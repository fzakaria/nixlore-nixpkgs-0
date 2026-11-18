From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mhcflurry: 2.3.29 -> 2.3.30
Date: Wed, 18 Nov 2026 00:24:34 +0000
Message-ID: <589687.rc4607626556@nixpkgs.nixlore.dev>
In-Reply-To: <589687.patch.7f5090d38ef4@nixpkgs.nixlore.dev>
References: <589687@nixpkgs.nixlore.dev> <589687.patch.7f5090d38ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589687#discussion_r4607626556
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
> @@ -30,14 +30,14 @@
>  
>  buildPythonPackage (finalAttrs: {

do we need to add filelocks https://github.com/openvax/mhcflurry/compare/2.3.29...2.3.30#diff-60f61ab7a8d1910d86d9fda2261620314edcae5894d5aaa236b821c7256badd7R40 ?

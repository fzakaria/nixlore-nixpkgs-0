From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 18:42:40 +0000
Message-ID: <514876.rc3203906357@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3202780028@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3202780028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3203906357
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +
> +  memtailor,

I don't know why it's there.  I must have gotten the docs mixed with another one of the packages at some point.

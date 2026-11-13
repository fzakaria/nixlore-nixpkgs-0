From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Fri, 13 Nov 2026 17:49:43 +0000
Message-ID: <511890.rc4566721878@nixpkgs.nixlore.dev>
In-Reply-To: <511890.rc4492472255@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev> <511890.rc4492472255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#discussion_r4566721878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -123,12 +131,19 @@ let
>        version = "v8.3.3.23+5";

That should get a comment straight above this list, otherwise people will keep asking about this.

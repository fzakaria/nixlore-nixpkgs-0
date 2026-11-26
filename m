From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Thu, 26 Nov 2026 13:20:42 +0000
Message-ID: <593521.rc4708937569@nixpkgs.nixlore.dev>
In-Reply-To: <593521.rc4708196379@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev> <593521.rc4708196379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#discussion_r4708937569
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
> @@ -95,6 +78,6 @@ let
>          license = lib.licenses.unfree;

Yeah, ill' just change it to free.

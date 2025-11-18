From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb: init at 0.2
Date: Tue, 18 Nov 2025 11:03:07 +0000
Message-ID: <458144.rc2537582792@nixpkgs.nixlore.dev>
In-Reply-To: <458144.rc2536820744@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev> <458144.rc2536820744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144#discussion_r2537582792
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocb/default.nix b/pkgs/development/ocaml-modules/ocb/default.nix

Oh, you are correct. That's actually quite funny.

For completeness sake this is where the executable stanza is defined in `0.2`: https://github.com/OCamlPro/ocb/blob/0.2/src/dune#L6

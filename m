From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb: init at 0.2
Date: Tue, 18 Nov 2025 09:27:37 +0000
Message-ID: <458144.rc2537086658@nixpkgs.nixlore.dev>
In-Reply-To: <458144.rc2536820744@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev> <458144.rc2536820744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144#discussion_r2537086658
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocb/default.nix b/pkgs/development/ocaml-modules/ocb/default.nix

No it is not what I try to say. ocb at version 0.2 does not use any of these libraries (neither the library nor the binary). The `src/bin/dune` file the OP is referring to does not even exist! He is talking about a software that is not the one being packaged there.

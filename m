From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: init at 0.1.8
Date: Thu, 05 Feb 2026 05:25:17 +0000
Message-ID: <486700.c3851162608@nixpkgs.nixlore.dev>
In-Reply-To: <486700@nixpkgs.nixlore.dev>
References: <486700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486700#issuecomment-3851162608
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per #487079, enabling this requires a an edit to your shell startup script. You might want to look at https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/direnv.nix to see how it handles bash/zsh/fish/etc. integration.

Im aware and plan to make a module for this, but im entirely new to that so i will make it in a seperate PR so that this package and the module dont block each others progress

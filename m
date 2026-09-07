From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper8: fix build failure on `*-linux` platforms
Date: Mon, 07 Sep 2026 22:41:23 +0000
Message-ID: <556857.c5576305661@nixpkgs.nixlore.dev>
In-Reply-To: <556857@nixpkgs.nixlore.dev>
References: <556857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556857#issuecomment-5576305661
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not a typical build history or state of a package newly introduced to nixpkgs https://hydra.nixos.org/job/nixos/unstable/nixpkgs.hyper8.x86_64-linux/all :thinking: 

_([darwin seems to build however](https://hydra.nixos.org/job/nixpkgs/unstable/hyper8.aarch64-darwin))_

* ref https://github.com/NixOS/nixpkgs/pull/537137

would perhaps @sorooris also be interested in maintaining this?

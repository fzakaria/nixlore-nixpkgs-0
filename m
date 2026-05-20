From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: init at 0.2.4.8
Date: Wed, 20 May 2026 19:53:35 +0000
Message-ID: <522032.c4502105181@nixpkgs.nixlore.dev>
In-Reply-To: <522032@nixpkgs.nixlore.dev>
References: <522032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522032#issuecomment-4502105181
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think those would better suit a module. I did make a very **LIMITED** mock module when I started packaging this, but it really only covers the bare minimum. If pkgs.bambuddy gets upstreamed I think in the future it would make sense for someone to contribute a feature-rich module.

https://radicle.network/nodes/seed.onatustun.com/rad:zVH7U6HxxwtdWd2WwHBBK7uUEn4Q/tree/nixos-module.nix

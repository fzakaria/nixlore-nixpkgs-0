From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.6.1 -> 1.7.0
Date: Wed, 03 Jun 2026 10:52:25 +0000
Message-ID: <525790.c4611572536@nixpkgs.nixlore.dev>
In-Reply-To: <525790@nixpkgs.nixlore.dev>
References: <525790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525790#issuecomment-4611572536
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` build seems to get stuck in `Compiling tuwunel v1.7.0`.

I was able to reproduce Hydra's result: https://hydra.nixos.org/build/330696187/nixlog/1

Probably not worth escalating it if I'm the only one affected.

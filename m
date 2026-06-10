From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware: Enable of_pmem/nd_pmem for U-Boot netinst
Date: Wed, 10 Jun 2026 11:33:48 +0000
Message-ID: <527458.c4669704888@nixpkgs.nixlore.dev>
In-Reply-To: <527458@nixpkgs.nixlore.dev>
References: <527458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527458#issuecomment-4669704888
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on a SpacemiT K1 (riscv64) board as well, with a cross'd minimal ISO. Some hacks were definitely involved to chainload a recent mainline U-Boot.

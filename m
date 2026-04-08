From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.util-linuxMinimal: fix build
Date: Wed, 08 Apr 2026 06:55:38 +0000
Message-ID: <507581.c4204387112@nixpkgs.nixlore.dev>
In-Reply-To: <507581@nixpkgs.nixlore.dev>
References: <507581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507581#issuecomment-4204387112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebuild: linux 58758

That was unnecessary in current `staging-next`, so I'll delay applying the patch on non-musl to the `staging` branch.

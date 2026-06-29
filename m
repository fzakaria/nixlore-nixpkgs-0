From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splayer: fix runtime packaging with pnpm 10
Date: Mon, 29 Jun 2026 17:05:48 +0000
Message-ID: <536722.c4835102567@nixpkgs.nixlore.dev>
In-Reply-To: <536722@nixpkgs.nixlore.dev>
References: <536722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536722#issuecomment-4835102567
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintenance of this package has been discontinued; new development is taking place in [SPlayer-Dev/SPlayer-Next](https://github.com/SPlayer-Dev/SPlayer-Next). Once a release is published from that repository, this package will be deprecated.

Upstream has currently marks this project as maintenance mode, not deprecated.

This PR is only meant to prevent the package from being broken by the pnpm security-related change in nixpkgs.

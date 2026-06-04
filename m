From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snakemake-storage-plugin-xrootd: disable tests on darwin
Date: Thu, 04 Jun 2026 22:30:42 +0000
Message-ID: <528152.c4626582038@nixpkgs.nixlore.dev>
In-Reply-To: <528152@nixpkgs.nixlore.dev>
References: <528152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528152#issuecomment-4626582038
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: https://hydra.nixos.org/build/330714583

Fails with a relaxed sandbox, works with `sandbox=false`. (aarch64-darwin)

I'm going to approve this.

From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ase: 3.25.0-unstable-2025-06-24 -> 3.26.0 and python3Packages.dscribe: disable tests that fail under ase 3.26
Date: Mon, 01 Sep 2025 07:47:10 +0000
Message-ID: <438971.c3241243511@nixpkgs.nixlore.dev>
In-Reply-To: <438971@nixpkgs.nixlore.dev>
References: <438971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438971#issuecomment-3241243511
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After manually checking out commits and rebased onto master,

- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist

Above packages built successfully.

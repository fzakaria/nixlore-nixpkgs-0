From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] matrix-synapse-unwrapped: 1.153.0 -> 1.154.0
Date: Tue, 09 Jun 2026 13:53:19 +0000
Message-ID: <528881.c4660474465@nixpkgs.nixlore.dev>
In-Reply-To: <528881@nixpkgs.nixlore.dev>
References: <528881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528881#issuecomment-4660474465
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/331430286
> substituteStream() in derivation matrix-synapse-1.154.0: ERROR: pattern attrs\>=26.1.0\,\!=21.1.0 doesn't match anything in file 'pyproject.toml'

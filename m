From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Tue, 21 Jul 2026 04:42:58 +0000
Message-ID: <449436.c5030238109@nixpkgs.nixlore.dev>
In-Reply-To: <449436@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#issuecomment-5030238109
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.mpi4py failed to pass checkphase on aarch64-darwin for the same reason servrname was not provided on node sweeping-filly
See https://hydra.nixos.org/build/338841853/nixlog/1
ping @mweineit for help

From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Sun, 03 May 2026 01:18:19 +0000
Message-ID: <455432.c4365108122@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#issuecomment-4365108122
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other issue is that the iristest and the plotly kaliedo test no longer work, which they did in 33ab1163d4cc49643926cb90090ed9fcd0e20199. I'm very tempted to rollback choreographer and kaleido to the versions I know work in the nix sandbox.

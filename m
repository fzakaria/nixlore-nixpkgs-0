From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hdf5plugin: unbreak by propagating zfp' through c-blosc2
Date: Tue, 10 Nov 2026 06:51:47 +0000
Message-ID: <584682.c6761068637@nixpkgs.nixlore.dev>
In-Reply-To: <584682@nixpkgs.nixlore.dev>
References: <584682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584682#issuecomment-6761068637
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will probably magically fix silx and fabio as well (7 less hydra failures!).

I've tried the MR and it compiles.

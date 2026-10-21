From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-{mes,musl*}: Fix broken fetches
Date: Wed, 21 Oct 2026 18:57:32 +0000
Message-ID: <576526.c6324052942@nixpkgs.nixlore.dev>
In-Reply-To: <576526@nixpkgs.nixlore.dev>
References: <576526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576526#issuecomment-6324052942
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've successfully built the bootstrap by cherry-picking the 2nd patch from this PR ("minimal-bootstrap.tinycc-{mes,musl*}: fetch from mirror") onto the gcc fix from https://github.com/NixOS/nixpkgs/pull/576623

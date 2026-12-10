From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: add smoke test to passthru.tests
Date: Thu, 10 Dec 2026 22:46:24 +0000
Message-ID: <600512.r6289695587@nixpkgs.nixlore.dev>
In-Reply-To: <600512@nixpkgs.nixlore.dev>
References: <600512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600512#pullrequestreview-6289695587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not run this in `postCheck`?
Also, can you link to https://github.com/cython/cython/blob/3.3.2/pyproject.toml#L15-L21 in a comment?

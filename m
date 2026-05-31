From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.warp: skip tests on darwin due to sandbox
Date: Sun, 31 May 2026 15:36:29 +0000
Message-ID: <526369.r4397136794@nixpkgs.nixlore.dev>
In-Reply-To: <526369@nixpkgs.nixlore.dev>
References: <526369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526369#pullrequestreview-4397136794
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah let's do this change. 
The rebuilds are darwin-only so maybe we merge straight to master?

Reviewed-by: alexfmpe <alexfmpe@users.noreply.github.com>

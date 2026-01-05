From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Mon, 05 Jan 2026 10:55:35 +0000
Message-ID: <472498.c3709937231@nixpkgs.nixlore.dev>
In-Reply-To: <472498@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#issuecomment-3709937231
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikatammi Ampere Q80-30 (80C) https://github.com/NixOS/infra/blob/7a4d2757a43d073de06e9ebeb672d9d015b28bc6/builders/flake-module.nix#L34-L38

If it's just a matter of CPU support, disabling the test suite is of course completely acceptable.

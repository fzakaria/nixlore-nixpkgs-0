From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.astropy: add optional dependency uncompresspy, reduce test dependencies
Date: Sat, 15 Nov 2025 21:47:25 +0000
Message-ID: <462040.r3468401203@nixpkgs.nixlore.dev>
In-Reply-To: <462040@nixpkgs.nixlore.dev>
References: <462040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462040#pullrequestreview-3468401203
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message is a bit confusing: `pytest-cov` is not used on branch `master`, and the amount of total test dependencies is not reduced but vice versa :).

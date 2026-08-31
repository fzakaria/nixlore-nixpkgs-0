From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshell 0.0.36 -> 0.0.116
Date: Mon, 31 Aug 2026 07:18:57 +0000
Message-ID: <558109.c5475079638@nixpkgs.nixlore.dev>
In-Reply-To: <558109@nixpkgs.nixlore.dev>
References: <558109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558109#issuecomment-5475079638
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn would you take a look? There is a test that fails on my local flake but succeeds with nix-build -A openshell.

If that's flaky I am happy to skip that test, but the CI is green.


Does the CI run tests?

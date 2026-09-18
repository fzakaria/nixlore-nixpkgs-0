From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.109.1 -> 1.6.0
Date: Fri, 18 Sep 2026 16:04:52 +0000
Message-ID: <564043.c5732698323@nixpkgs.nixlore.dev>
In-Reply-To: <564043@nixpkgs.nixlore.dev>
References: <564043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564043#issuecomment-5732698323
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage thanks for disabling the tests. It was about to be my first update this morning.

FYI, Hydra builds Darwin with `sandbox=false`, so we Darwin maintainers have gotten a bit relaxed about sandbox issues.

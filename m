From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Mon, 01 Jun 2026 11:16:44 +0000
Message-ID: <526691.r4400677752@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#pullrequestreview-4400677752
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a new dependency `cuda-tile`: https://github.com/flashinfer-ai/flashinfer/blob/v0.6.12/requirements.txt#L3

It's packaged in https://github.com/NixOS/nixpkgs/pull/526703 / https://github.com/NixOS/nixpkgs/pull/526920.

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.bittensor: 10.5.0 -> 11.0.1
Date: Sat, 01 Aug 2026 19:40:19 +0000
Message-ID: <546372.r4835577365@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372#pullrequestreview-4835577365
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* bittensor-core init lgtm
* drops lgtm
* there seems to be a merge conflict
* are there any CI built assets in the pypi sdist? Is it needed to maybe set `meta.sourceProvenance`?
* there are a lot of removed dependencies, is this explained by the new rust core?

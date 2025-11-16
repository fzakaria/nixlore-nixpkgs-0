From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logana: Init at 1.0.1
Date: Sun, 16 Nov 2025 16:07:31 +0000
Message-ID: <462283.r3470273110@nixpkgs.nixlore.dev>
In-Reply-To: <462283@nixpkgs.nixlore.dev>
References: <462283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462283#pullrequestreview-3470273110
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is your own package, please consider whether this package is suitable for Nixpkgs based on the [package guidelines here](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). In particular:

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

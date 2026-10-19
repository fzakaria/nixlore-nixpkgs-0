From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Mon, 19 Oct 2026 06:41:18 +0000
Message-ID: <575385.r5567627524@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#pullrequestreview-5567627524
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These are my most pressing comments. In addition however, I'd personally split the commits. I wanted to do that at least for `scipp`, which is the only package I maintain, but I ended up doing it for the whole PR. Please split the commits at least with scipp as I did in my `bump-plotly-family` branch:

https://github.com/NixOS/nixpkgs/compare/master...doronbehar:nixpkgs:bump-plotly-family?expand=1

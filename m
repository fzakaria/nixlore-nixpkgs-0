From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsnip: update package name to `parsnip-cif`; parsnip-cif: fix build; parsnip-cif: add debtquity as maintainer; freud: update package name to `freud-analysis`; freud-analysis: fix build; freud-analysis: add debtquity as maintainer
Date: Wed, 28 Oct 2026 10:35:34 +0000
Message-ID: <579385.c6466748724@nixpkgs.nixlore.dev>
In-Reply-To: <579385@nixpkgs.nixlore.dev>
References: <579385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579385#issuecomment-6466748724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. Besides the above review comment, my only complaints are that the commit messages were pretty wrong. I fixed them myself, and will push in a few minutes, because I maintain all of these packages so I view it as my responsibility to get this PR merged quickly. Please see my corrected changes to the commit messages to learn. Basically the `python3Packages.` prefix is important, and more important is pointing to the commits or PRs upstream and downstream that caused this to fail.

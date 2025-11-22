From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_windsurf_1.12.32_=E2=86=92_1.12.35?=
Date: Sat, 22 Nov 2025 16:33:10 +0000
Message-ID: <463924.c3566864841@nixpkgs.nixlore.dev>
In-Reply-To: <463924@nixpkgs.nixlore.dev>
References: <463924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463924#issuecomment-3566864841
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Essentially, I'm used to the rolling release model of Arch. And everything that doesn't have the same version as upstream, I see as outdated.

If that's your need, please learn how to use the update tools and submit your own PRs. We're all volunteers here.

Normally, Windsurf gets picked up by the automatic update bot within a couple days of a new release. That bot is the quickest route as I don't have to wait for somebody else to merge the PR, I can do it myself as one of its maintainers.

In any case, once a PR is approved and merged you can expect a delay of up to a week before it shows up in `nixpkgs-unstable`. There's really no point in badgering the maintainers.

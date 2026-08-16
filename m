From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stb: 0-unstable-2023-01-29 -> 0-unstable-2026-04-15
Date: Sun, 16 Aug 2026 02:46:45 +0000
Message-ID: <546521.r4945235332@nixpkgs.nixlore.dev>
In-Reply-To: <546521@nixpkgs.nixlore.dev>
References: <546521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546521#pullrequestreview-4945235332
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For the stb_image.h change: tested all four games build and run with these patches cherry-picked on master. Two fail on master and require https://github.com/NixOS/nixpkgs/pull/553186 to build (unrelated to this PR).

Reviewed-by: qubitnano <qubitnano@users.noreply.github.com>

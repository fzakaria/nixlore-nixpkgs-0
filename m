From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-newsfeed: make it work with sphinx 9.1
Date: Tue, 24 Feb 2026 23:24:35 +0000
Message-ID: <493590.r3851035528@nixpkgs.nixlore.dev>
In-Reply-To: <493590@nixpkgs.nixlore.dev>
References: <493590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493590#pullrequestreview-3851035528
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh I see you already opened an upstream PR for this, in that case please use fetchpatch instead of vendoring the patch, and add a comment near the patch linking to the upstream PR.

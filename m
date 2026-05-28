From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: only create one derivation for mes sources
Date: Thu, 28 May 2026 00:10:21 +0000
Message-ID: <519568.c4559717873@nixpkgs.nixlore.dev>
In-Reply-To: <519568@nixpkgs.nixlore.dev>
References: <519568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519568#issuecomment-4559717873
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. However, if this was made based on the PR you mentioned, then I think it's more appropriate to cherry-pick the commits from there and preserve authorship, and then add any further improvements on top.

Can do if @Aleksanaa would like. IIRC, the original commit failed to build, and I needed to add changes on top of it - and I typically like each commit to be independently sane, which is why I chose to amend.

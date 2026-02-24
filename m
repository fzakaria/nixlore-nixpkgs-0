From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-newsfeed: make it work with sphinx 9.1
Date: Tue, 24 Feb 2026 23:45:11 +0000
Message-ID: <493590.c3955372298@nixpkgs.nixlore.dev>
In-Reply-To: <493590@nixpkgs.nixlore.dev>
References: <493590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493590#issuecomment-3955372298
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I remember using `fetchpatch` targeting PRs is discouraged, since changes to the PR might lead to the commit to be GCed. In this case vendoring is the correct approach.

Make sense.

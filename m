From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mockfs: fix build
Date: Mon, 04 May 2026 13:44:21 +0000
Message-ID: <516509.r4220561882@nixpkgs.nixlore.dev>
In-Reply-To: <516509@nixpkgs.nixlore.dev>
References: <516509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516509#pullrequestreview-4220561882
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM in principle, but upstream [looks abandoned](https://github.com/mockfs/mockfs), the package is unmaintained in nixpkgs and we don't have any consumers in nixpkgs, so maybe it'd be better to drop?

Reviewed-by: thunze <thunze@users.noreply.github.com>

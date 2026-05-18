From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyquil: disable on python 3.13+
Date: Mon, 18 May 2026 21:26:49 +0000
Message-ID: <521590.r4314080910@nixpkgs.nixlore.dev>
In-Reply-To: <521590@nixpkgs.nixlore.dev>
References: <521590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521590#pullrequestreview-4314080910
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

More context: https://github.com/rigetti/pyquil/issues/1816#issuecomment-4079049263

TL;DR: There's a v5 branch that supports Python 3.13, but upstream has only released rc versions so far, so disabling makes sense here.

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>

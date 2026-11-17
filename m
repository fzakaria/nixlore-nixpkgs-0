From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hooky: build with justStaticExecutables
Date: Tue, 17 Nov 2026 00:21:46 +0000
Message-ID: <579270.r5930389542@nixpkgs.nixlore.dev>
In-Reply-To: <579270@nixpkgs.nixlore.dev>
References: <579270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579270#pullrequestreview-5930389542
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. i am a Bit dubious about how it's hardcoding a ghc version (presumably it's because it requires ghc 9.12 tho). i am also half surprised it's not being pulled from hackage. either way. this change seems fine!

Reviewed-by: lf- <lf-@users.noreply.github.com>

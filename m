From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Wed, 22 Jul 2026 18:17:26 +0000
Message-ID: <540488.c5049805426@nixpkgs.nixlore.dev>
In-Reply-To: <540488@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#issuecomment-5049805426
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting our policy regarding security-critical packages which includes browsers: 

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

Do we have an active committer willing to maintain this?

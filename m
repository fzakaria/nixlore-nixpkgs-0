From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.8.2 -> 5.9.4
Date: Wed, 09 Dec 2026 18:49:49 +0000
Message-ID: <599951.c7562151892@nixpkgs.nixlore.dev>
In-Reply-To: <599951@nixpkgs.nixlore.dev>
References: <599951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599951#issuecomment-7562151892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we update this, we should fix the downstream `pgadmin4` package ([e8488f1](https://github.com/NixOS/nixpkgs/commit/e8488f1304df578369f36b909483f0998b2acf66))

We don't introduce new instances of `overrideAttrs`.

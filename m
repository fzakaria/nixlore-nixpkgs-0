From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] python3Packages.twisted: 25.5.0 -> 26.4.0
Date: Fri, 05 Jun 2026 14:27:44 +0000
Message-ID: <524507.c4632619880@nixpkgs.nixlore.dev>
In-Reply-To: <524507@nixpkgs.nixlore.dev>
References: <524507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524507#issuecomment-4632619880
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure about backporting to stable?

No. And I said as much in #security:nixos.org.
But I won't be the one to find the exact commits fixing vulnerabilities and apply them using fetchpatch. I don't care enough about the stable branches.

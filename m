From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpaper: enable tests
Date: Sun, 01 Mar 2026 00:47:18 +0000
Message-ID: <489012.c3978734915@nixpkgs.nixlore.dev>
In-Reply-To: <489012@nixpkgs.nixlore.dev>
References: <489012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489012#issuecomment-3978734915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To my knowledge, `pytest` runs tests sequentially. Is it worth to get parallelization in there, for example with `pytest-xdist`? I'm by no means an expert here, just repeating quick google results :)

If it works reliable, I would say yes.

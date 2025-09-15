From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 12:04:00 +0000
Message-ID: <443130.r3224269982@nixpkgs.nixlore.dev>
In-Reply-To: <443130@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130#pullrequestreview-3224269982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternative solution would be to build stack with GHC 9.8 which still has Cabal == 3.10.*.

Seems like a valid option to me, considering the huge override. Any idea when they would release stack 3.8.0 with GHC 9.10 support?

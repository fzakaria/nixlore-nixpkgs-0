From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: add smoke test to passthru.tests
Date: Thu, 10 Dec 2026 22:49:39 +0000
Message-ID: <600512.c7603165300@nixpkgs.nixlore.dev>
In-Reply-To: <600512@nixpkgs.nixlore.dev>
References: <600512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600512#issuecomment-7603165300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build failure above invokes a missing `redirects-nixpkgs`. Possibly a transient error with Github?

You need to rebase on a commit that includes https://github.com/NixOS/nixpkgs/pull/595844.

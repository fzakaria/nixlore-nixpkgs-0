From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Wed, 16 Jul 2025 22:42:11 +0000
Message-ID: <425560.c3081563395@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3081563395
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if the tests require the next work should we revert the PR to disable them ?

Do they require the network? The error message points to some incompatibility with our version of tree-sitter.

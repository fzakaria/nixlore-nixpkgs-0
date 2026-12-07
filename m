From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRubyGem, bundlerEnv, ruby.withPackages: enable strictDeps, structuredAttrs
Date: Mon, 07 Dec 2026 13:35:07 +0000
Message-ID: <595670.c7483707694@nixpkgs.nixlore.dev>
In-Reply-To: <595670@nixpkgs.nixlore.dev>
References: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670#issuecomment-7483707694
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related question: I tested my change to `stubs.nix` via the repl, but that whole part of the test framework for Ruby seems to be broken, or at least have outdated documentation in the files (eval errors everywhere). Anyone know if this is expected / should something be cleaned up (outside of this PR)?

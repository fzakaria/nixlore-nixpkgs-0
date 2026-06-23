From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Tue, 23 Jun 2026 21:31:00 +0000
Message-ID: <534687.c4783634040@nixpkgs.nixlore.dev>
In-Reply-To: <534687@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#issuecomment-4783634040
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never touched `release-cross` before and not familiar with appetite for increasing scope of the hydra build count. Do we want to add the `tree-sitter.builtGrammars` to the `wasi32` set?

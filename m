From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc928Bindist: produce bindist for loongarch64-linux
Date: Wed, 30 Jul 2025 11:02:01 +0000
Message-ID: <429571.c3135813867@nixpkgs.nixlore.dev>
In-Reply-To: <429571@nixpkgs.nixlore.dev>
References: <429571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429571#issuecomment-3135813867
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should figure out CI, i.e. what bindists to actually build and test. We should start small since bindists mean a lot of sort of redundant data gets put into the space. I think a good candidate would be cross compiling the riscv64-linux bindist which can be done from GHC 9.4.8.

cc @AlexandreTunstall

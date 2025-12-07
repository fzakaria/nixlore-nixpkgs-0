From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars.tree-sitter-slint: init tree-sitter-slint
Date: Sun, 07 Dec 2025 23:19:53 +0000
Message-ID: <433440.c3623743145@nixpkgs.nixlore.dev>
In-Reply-To: <433440@nixpkgs.nixlore.dev>
References: <433440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433440#issuecomment-3623743145
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well the parser itself is the same. If you build that derivation it's just a shared library. Looking at this, I thought of https://github.com/NixOS/nixpkgs/pull/394377#issuecomment-3623607148

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lsp-tree-sitter: 0.0.17 -> 0.0.18, unbreak
Date: Sat, 23 Aug 2025 18:21:06 +0000
Message-ID: <435923.c3217240142@nixpkgs.nixlore.dev>
In-Reply-To: <435923@nixpkgs.nixlore.dev>
References: <435923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435923#issuecomment-3217240142
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats the thing, reverting the `lsprotocol` bump doesn't even fix it, because then `lsprotocol` would fail...

From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] tree-sitter-grammars.tree-sitter-*: init various
Date: Wed, 15 Jul 2026 08:37:48 +0000
Message-ID: <540679.c4978602207@nixpkgs.nixlore.dev>
In-Reply-To: <540679@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679#issuecomment-4978602207
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what to do with the failed Python packages builds tho.

Thoes mean that that thees grammars are using deprecated featuers and should be updated, in the case of all of theese its `int argument support is deprecated`, thoose should be fixed in the upstream.

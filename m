From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] tree-sitter-grammars.tree-sitter-*: init various
Date: Fri, 17 Jul 2026 08:33:16 +0000
Message-ID: <540679.r4720839386@nixpkgs.nixlore.dev>
In-Reply-To: <540679@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679#pullrequestreview-4720839386
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Consider adding yourself as maintainer of the new grammars.

By the way I think you can add `excludeBrokenTreeSitterJson = true;` to the grammars for which the python bindings are failing

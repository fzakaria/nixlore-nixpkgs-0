From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.10.2 -> 2.10.3
Date: Fri, 06 Mar 2026 11:33:53 +0000
Message-ID: <497163.c4011206461@nixpkgs.nixlore.dev>
In-Reply-To: <497163@nixpkgs.nixlore.dev>
References: <497163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497163#issuecomment-4011206461
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Do you know why it says the tests failed ?
I ran locally with `NIXPKSG_ALLOW_UNFREE=1 nix build github:r-ryantm/nixpkgs/77f85938193de603c1d7245e769f29029085ea83#n8n.passthru.tests --impure` and it worked fine.

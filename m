From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] louvain-community, arjun-cnf: fix build with cmake4
Date: Wed, 22 Oct 2025 13:09:36 +0000
Message-ID: <454506.c3432293802@nixpkgs.nixlore.dev>
In-Reply-To: <454506@nixpkgs.nixlore.dev>
References: <454506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454506#issuecomment-3432293802
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, updating `arjun-cnf` to `2.6.1` comes with higher cmake version bound already but that can be done in a separate PR, but maybe leave a comment to remove the flag after update

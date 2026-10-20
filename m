From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.59.0 -> 0.60.0
Date: Tue, 20 Oct 2026 16:02:14 +0000
Message-ID: <576203.c6295269568@nixpkgs.nixlore.dev>
In-Reply-To: <576203@nixpkgs.nixlore.dev>
References: <576203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576203#issuecomment-6295269568
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test should cover it. I dont think its run by default by the updating bot, we have to mark this.

We should leave the list of skipped tests in case the next person wants to re-enable the tests after vector reaches 1.0 and is more stable

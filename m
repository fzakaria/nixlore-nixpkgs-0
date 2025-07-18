From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 04:22:54 +0000
Message-ID: <426211.c3086672763@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3086672763
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther Any idea why https://github.com/NixOS/nixpkgs/actions/runs/16358006170/job/46220573630?pr=426211 is unhappy but the eval CI passed, by the way?

I’m a bit worried about ^ masking eval issues here, so I sort of want to wait to hear from Wolfgang. But otherwise I like the state of the PR.

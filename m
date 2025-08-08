From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_claude-code_0.2.109_=E2=86=92_1.0.69?=
Date: Fri, 08 Aug 2025 12:44:35 +0000
Message-ID: <431974.c3167765949@nixpkgs.nixlore.dev>
In-Reply-To: <431974@nixpkgs.nixlore.dev>
References: <431974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431974#issuecomment-3167765949
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds reasonable! I tried to create an automatic port PR which failed. I can either manually back-port or figure out what went wrong with the automated port. See: [#431864 (comment)](https://github.com/NixOS/nixpkgs/pull/431864#issuecomment-3167744097).

Seems to me that the PR you're linking "only" updates from 1.0.70 -> 1.0.71 so there's a few versions missing, maybe that's why an automatic PR fails?

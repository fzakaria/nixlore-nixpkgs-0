From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/swap: trigger device readiness
Date: Sun, 12 Jul 2026 16:12:44 +0000
Message-ID: <535450.r4680355448@nixpkgs.nixlore.dev>
In-Reply-To: <535450@nixpkgs.nixlore.dev>
References: <535450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535450#pullrequestreview-4680355448
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've been running with this on 26.05 ever since I made the original patch.

I find this to be quite a critical regression that ought to be fixed and I really don't see how this would break anything (at worst this should be a no-op).

Reviewed-by: Atemu <Atemu@users.noreply.github.com>

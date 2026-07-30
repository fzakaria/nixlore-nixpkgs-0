From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: use rust-jemalloc-sys to fix 16k pagesize
Date: Thu, 30 Jul 2026 20:59:27 +0000
Message-ID: <547511.r4823186522@nixpkgs.nixlore.dev>
In-Reply-To: <547511@nixpkgs.nixlore.dev>
References: <547511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547511#pullrequestreview-4823186522
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!  Would be good to make sure Darwin works if you haven't already.  Sometimes it needs something different, like rust-jemalloc-sys-unprefixed or whatever it's called.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>

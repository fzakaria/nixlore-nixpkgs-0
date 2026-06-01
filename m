From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] nixos/fonts: add Noto CJK to default fonts
Date: Mon, 01 Jun 2026 23:25:19 +0000
Message-ID: <526923.r4405322288@nixpkgs.nixlore.dev>
In-Reply-To: <526923@nixpkgs.nixlore.dev>
References: <526923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526923#pullrequestreview-4405322288
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This effectively reverts #490548 & #493968, which were backports of PRs reverted by the PR that we are backporting here. Makes sense?

Anyways, I was the author of the original PR and I think I did a pretty good job, so an approve to the backport from me

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>

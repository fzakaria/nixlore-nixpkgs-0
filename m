From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncoid: allow `@timer` syscalls
Date: Sun, 28 Jun 2026 16:48:17 +0000
Message-ID: <536167.c4826751466@nixpkgs.nixlore.dev>
In-Reply-To: <536167@nixpkgs.nixlore.dev>
References: <536167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536167#issuecomment-4826751466
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need a backport?

As of right now, nixos-26.05 is still using pv-1.10.5 so no backport is strictly necessary. But if someone feels strongly it can be done as a precaution

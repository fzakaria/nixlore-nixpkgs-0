From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 11 Apr 2026 15:00:02 +0000
Message-ID: <446307.c4229630293@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4229630293
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure if I accidently failed the rebasing step regarding `nixos/modules/services/security/crowdsec-firewall-bouncer.nix` [...]

Looking at the file, it seems fine to me.

Also, #476651 has recently been merged to master so [the related modifications](https://github.com/NixOS/nixpkgs/pull/446307/changes#diff-d69484e6f2a8f8df53068a955383f963736cd146397f45250a9388c6fb5be3a3R322-R339) should not appear as changes in your PR after a rebase from master

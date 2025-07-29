From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ceph 19.2.3
Date: Tue, 29 Jul 2025 21:36:47 +0000
Message-ID: <429445.r3069273662@nixpkgs.nixlore.dev>
In-Reply-To: <429445@nixpkgs.nixlore.dev>
References: <429445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429445#pullrequestreview-3069273662
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm from a fairly surface look at the diff and a more in-depth scrolling through the changelog

Since it'll hit *staging* anyway, and you confirmed it to build, I think we can merge this.

> I tested it on the patches from #427905 rebased onto `nixos-unstable`.

Credit where credit is due; that'd be way too much rebuilding for me right now, tip of the hat to you.

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>

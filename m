From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Sat, 25 Oct 2025 19:31:00 +0000
Message-ID: <455186.c3447681545@nixpkgs.nixlore.dev>
In-Reply-To: <455186@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#issuecomment-3447681545
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @benaryorg Which ones (beyond #443671) does it conflict with? Just we we know what we need to ping / clean up.

Potential conflicts I was aware of:

- #443671
  - listed for completeness sake
- #440226
  - seems to either have no actual conflicts, or the push in-between already fixed it
- #440224
  - which is already merged

Unless I missed some it seems nothing unexpected had any conflicts then.

> > Do you mean that they start with `pkgs/`?
> 
> Yes.

I apologise for that (and at least this embarrassment will serve to help me remember the correct commit message conventions).

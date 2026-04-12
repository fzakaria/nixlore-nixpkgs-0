From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: use with<Pkg> flags instead overriding packages to null
Date: Sun, 12 Apr 2026 18:54:39 +0000
Message-ID: <490276.c4232512814@nixpkgs.nixlore.dev>
In-Reply-To: <490276@nixpkgs.nixlore.dev>
References: <490276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490276#issuecomment-4232512814
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've managed to merge Ceph 20.2.1 in #494583 now (read: it's on *master*).
Would you be willing to rebase/redo this PR on top of that (rather big) change?
Otherwise I'd see whether I can eventually get around to doing so.
A fellow maintainer has also added some [additional notes in a collapsible block in a comment](https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4214936126), just in case they would be helpful.

From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 13 Oct 2026 05:53:31 +0000
Message-ID: <535319.r5499278452@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#pullrequestreview-5499278452
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd like to get this to merge now before breaking changes freeze of NixOS 26.11 (2026-10-26). What needs to be done 

- the commits need to fulfill our commit guidelines, i.e. here remove the conventional commits, and use nixpkgs commit structure like you did with the earlier commits. Where possible also squash the commits into older ones to keep the commit list readable.
- The comment below should get resolved or answered.

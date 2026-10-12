From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: 3.17.0 -> 3.17.1
Date: Mon, 12 Oct 2026 10:51:35 +0000
Message-ID: <573133.r5489708635@nixpkgs.nixlore.dev>
In-Reply-To: <573133@nixpkgs.nixlore.dev>
References: <573133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573133#pullrequestreview-5489708635
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

QoL patch, pretty minor.

It fixes completion handlers and `--command` snippet quoting, and makes the `ver` ice clone the named branch so `depth` keeps it.
The rest is docs, CI and test updates, with no breaking changes. 

Release notes: https://github.com/zdharma-continuum/zinit/compare/v3.17.0...v3.17.1

Reviewed-by: kaynetik <kaynetik@users.noreply.github.com>

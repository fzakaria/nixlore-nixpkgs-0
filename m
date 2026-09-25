From: "timblechmann" <timblechmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-filters: fix src and remove homepage
Date: Fri, 25 Sep 2026 08:02:24 +0000
Message-ID: <566582.c5829031817@nixpkgs.nixlore.dev>
In-Reply-To: <566582@nixpkgs.nixlore.dev>
References: <566582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566582#issuecomment-5829031817
X-GitHub-Login: timblechmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every time I re-try downloading with nix, I get a different hash, but the same failure: `not in gzip format`.

yes, this is is a side effect of our server being moved behind anubis. not sure what's a good way to unblock nix

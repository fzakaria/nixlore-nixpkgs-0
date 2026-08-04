From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: fix certificate generation with PyOpenSSL 26
Date: Tue, 04 Aug 2026 19:46:09 +0000
Message-ID: <548035.c5183826686@nixpkgs.nixlore.dev>
In-Reply-To: <548035@nixpkgs.nixlore.dev>
References: <548035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548035#issuecomment-5183826686
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Caveat: upstream have not merged [deluge-torrent/deluge#514](https://github.com/deluge-torrent/deluge/pull/514) yet. Is it OK to merge a patch that depends on an unmerged upstream fix?

Relying on unmerged upstream work is reasonable here

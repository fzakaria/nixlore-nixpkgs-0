From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ntpd-rs
Date: Mon, 16 Mar 2026 20:32:19 +0000
Message-ID: <497682.c4070425296@nixpkgs.nixlore.dev>
In-Reply-To: <497682@nixpkgs.nixlore.dev>
References: <497682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497682#issuecomment-4070425296
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It's building for me on both `master` and `release-25.11`.~~

My bad, it indeed doesn't build.  It was only working because nix was pulling from cache.

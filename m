From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostel: 0.59.0 -> 0.67.0; add deejayem to maintainers
Date: Thu, 26 Nov 2026 12:59:52 +0000
Message-ID: <592200.c7192735257@nixpkgs.nixlore.dev>
In-Reply-To: <592200@nixpkgs.nixlore.dev>
References: <592200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592200#issuecomment-7192735257
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing  @panchoh . I just used `emacs -Q -L <store-path>/share/emacs/site-lisp/elpa/ghostel-0.67.0 -l ghostel-autoloads` and `emacs -L <store-path>/share/emacs/site-lisp/elpa/ghostel-0.67.0`, after using nix-build, but probably your way is better.

What's the usual way of getting the attention of a committer to merge emacs package changes?

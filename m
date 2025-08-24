From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 21:50:05 +0000
Message-ID: <436020.rc2296818556@nixpkgs.nixlore.dev>
In-Reply-To: <436020.rc2296811683@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev> <436020.rc2296811683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#discussion_r2296818556
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

I am not familiar with `nixpkgs-review-gha`.  But for `nixpkgs-review`, [by default](https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file#checkout-strategy-recommend-for-r-ryantm--cachix) it will use the latest target branch (master here) and you do not need to sync and force-push.

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 21:24:16 +0000
Message-ID: <436020.rc2296811683@nixpkgs.nixlore.dev>
In-Reply-To: <436020.patch.a019344338d8@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev> <436020.patch.a019344338d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#discussion_r2296811683
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

Does your last force-push change anything?  Or is it just to sync with master?  My personal suggestion is not to force-push if not necessary.  For example, it is not necessary to sync with master without resolving conflicts.

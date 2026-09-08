From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: emacsclient.desktop is broken when run with no file (ie from launcher)
Date: Tue, 08 Sep 2026 16:47:10 +0000
Message-ID: <561300.c5588689738@nixpkgs.nixlore.dev>
In-Reply-To: <561300@nixpkgs.nixlore.dev>
References: <561300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561300#issuecomment-5588689738
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot find out where the .desktop file comes from at a glance.  How do you "install" Emacs in your system?

Your Emacs store path looks interesting: `/nix/store/6yr4nyks2f81bp9jprimi2wd2vc4gl63-emacs-nodesktop-/`.  It probably does not come from Nixpkgs or Home-Manager.

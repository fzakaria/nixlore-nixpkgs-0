From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-*: fix dependencies issue
Date: Mon, 06 Oct 2025 14:39:06 +0000
Message-ID: <449026.rc2406723927@nixpkgs.nixlore.dev>
In-Reply-To: <449026.patch.76c50f54769a@nixpkgs.nixlore.dev>
References: <449026@nixpkgs.nixlore.dev> <449026.patch.76c50f54769a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449026#discussion_r2406723927
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix

If #400665 is merged, I think this PR is not needed any more.  I'll try to find some time to review that PR first and then I'll have a look at this PR.

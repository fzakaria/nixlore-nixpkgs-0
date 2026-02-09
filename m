From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Mon, 09 Feb 2026 14:19:01 +0000
Message-ID: <488172.rc2782905256@nixpkgs.nixlore.dev>
In-Reply-To: <488172.rc2782838617@nixpkgs.nixlore.dev>
References: <488172@nixpkgs.nixlore.dev> <488172.rc2782838617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488172#discussion_r2782905256
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix

Gah, yeah. Must have been re-added by the conflict autoresolve after the move to by-name. Removed.

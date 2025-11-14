From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Fri, 14 Nov 2025 06:04:45 +0000
Message-ID: <460970.rc2525879976@nixpkgs.nixlore.dev>
In-Reply-To: <460970.rc2525200051@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.rc2525200051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2525879976
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

Just as a side node: there are also a lot of different programs built into emacs that can be used that aren't related to editing at all like `calc-mode` which could be good to use as a standalone program which can be scripted into a minimalist setup on a terminal.

From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.25.1 -> 0.26
Date: Mon, 26 Jan 2026 17:15:12 +0000
Message-ID: <426759.rc2728503695@nixpkgs.nixlore.dev>
In-Reply-To: <426759.patch.ffd70beac506@nixpkgs.nixlore.dev>
References: <426759@nixpkgs.nixlore.dev> <426759.patch.ffd70beac506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426759#discussion_r2728503695
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix

The `memory-safety.patch` needs to be deleted as it's been already applied in https://gitweb.git.savannah.gnu.org/gitweb/?p=gettext.git;a=commitdiff;h=f98de965a08d1883a46ba5411922b54cc5125f14

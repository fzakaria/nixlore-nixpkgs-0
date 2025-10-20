From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: update-sources.py: use Sequoia instead of GnuPG
Date: Mon, 20 Oct 2025 00:23:47 +0000
Message-ID: <453639.rc2443576574@nixpkgs.nixlore.dev>
In-Reply-To: <453639.rc2443535679@nixpkgs.nixlore.dev>
References: <453639@nixpkgs.nixlore.dev> <453639.rc2443535679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453639#discussion_r2443576574
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
> @@ -1,7 +1,7 @@
>  {
>    "stable": {
>      "linux": {
> -      "version": "8.11.12",

botched branching. dfe99c3 was a prior attempt and is not part of this.
let me fix.

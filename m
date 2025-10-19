From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: update-sources.py: use Sequoia instead of GnuPG
Date: Sun, 19 Oct 2025 22:55:57 +0000
Message-ID: <453639.rc2443535679@nixpkgs.nixlore.dev>
In-Reply-To: <453639@nixpkgs.nixlore.dev>
References: <453639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453639#discussion_r2443535679
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
> @@ -1,7 +1,7 @@
>  {
>    "stable": {
>      "linux": {
> -      "version": "8.11.12",

downgrade ?

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gerrit_3_13: 3.13.10 -> 3.13.11; gerrit_3_14: 3.14.5 -> 3.14.6; gerrit_3_12: drop
Date: Fri, 13 Nov 2026 11:34:10 +0000
Message-ID: <587222.rc4562771030@nixpkgs.nixlore.dev>
In-Reply-To: <587222.rc4561969886@nixpkgs.nixlore.dev>
References: <587222@nixpkgs.nixlore.dev> <587222.rc4561969886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587222#discussion_r4562771030
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerrit/3_12.nix b/pkgs/by-name/ge/gerrit/3_12.nix

we should drop it now, there's no point carrying EOL versions into a stable release.

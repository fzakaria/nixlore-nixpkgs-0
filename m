From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanilla-wiiu: fix updater
Date: Sun, 04 Oct 2026 18:56:43 +0000
Message-ID: <570222.rc4178886454@nixpkgs.nixlore.dev>
In-Reply-To: <570222.patch.bf4720de687c@nixpkgs.nixlore.dev>
References: <570222@nixpkgs.nixlore.dev> <570222.patch.bf4720de687c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570222#discussion_r4178886454
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix

Ah, perfect!
I didn't know there was a version of gitUpdater made for git repos without stable tags, thanks for noticing the error over on the nixpkgs-update logs.

From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: fix hash mismatch on source
Date: Sat, 27 Sep 2025 14:44:09 +0000
Message-ID: <446519.rc2384196896@nixpkgs.nixlore.dev>
In-Reply-To: <446519.patch.699cb82fc110@nixpkgs.nixlore.dev>
References: <446519@nixpkgs.nixlore.dev> <446519.patch.699cb82fc110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446519#discussion_r2384196896
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix

You can add nix-update-script

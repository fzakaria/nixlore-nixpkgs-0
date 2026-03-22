From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Sun, 22 Mar 2026 18:05:47 +0000
Message-ID: <477313.rc2971857019@nixpkgs.nixlore.dev>
In-Reply-To: <477313.patch.58ee9486422c@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.patch.58ee9486422c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2971857019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix

Technically all python packages already have an update script but if we filter more specific we need to add it like here.

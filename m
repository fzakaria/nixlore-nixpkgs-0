From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2026.2.3 -> 2026.3.1
Date: Thu, 05 Mar 2026 02:32:08 +0000
Message-ID: <496442.rc2887218130@nixpkgs.nixlore.dev>
In-Reply-To: <496442.rc2886703717@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev> <496442.rc2886703717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442#discussion_r2887218130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix

We just rebase on the target branch and drop the commits that are identically. Otherwise, it is way too hard for me to keep track of what is already fixed in another branch.

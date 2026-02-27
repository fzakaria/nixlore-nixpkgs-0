From: "kim366" <kim366@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.3.1 -> 2.3.2
Date: Fri, 27 Feb 2026 07:32:45 +0000
Message-ID: <480799.rc2862968023@nixpkgs.nixlore.dev>
In-Reply-To: <480799.rc2838135911@nixpkgs.nixlore.dev>
References: <480799@nixpkgs.nixlore.dev> <480799.rc2838135911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480799#discussion_r2862968023
X-GitHub-Login: kim366
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix

This patch was hand-written by me because otherwise it didn't build.

I built this on unstable nixpkgs and it seems Orca Slicer's dependency version assumptions didn't match up with my versions

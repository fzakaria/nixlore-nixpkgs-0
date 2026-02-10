From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkgmap, mkgmap-splitter: migrate to by-name, modernize
Date: Tue, 10 Feb 2026 11:31:27 +0000
Message-ID: <485710.rc2787424113@nixpkgs.nixlore.dev>
In-Reply-To: <485710.patch.662079646ef2@nixpkgs.nixlore.dev>
References: <485710@nixpkgs.nixlore.dev> <485710.patch.662079646ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485710#discussion_r2787424113
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/splitter/default.nix b/pkgs/applications/misc/mkgmap/splitter/default.nix

Why did you remove all the comments? I think they are useful as they give more information on why the patch is needed, if they are true.

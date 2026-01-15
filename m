From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 15 Jan 2026 08:59:52 +0000
Message-ID: <451424.c3753640718@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#issuecomment-3753640718
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give a ilst of packages or script to get them? I'll try to fix it

Currently not on my pc, but i pretty much toke the json file genrated by `./pkgs/top-level/make-tarball.nix` and parsed it for missing `pname` keys. Can send it later in the day when im on my pc.

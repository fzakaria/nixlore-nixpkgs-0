From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x{11perf,calc,compmgr,eyes}: refactor and move to pkgs/by-name from xorg namespace
Date: Thu, 25 Sep 2025 10:54:02 +0000
Message-ID: <442325.c3333390370@nixpkgs.nixlore.dev>
In-Reply-To: <442325@nixpkgs.nixlore.dev>
References: <442325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442325#issuecomment-3333390370
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would try removing the space in postPatch and shebang patching in fixup.

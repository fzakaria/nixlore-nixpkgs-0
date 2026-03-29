From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_jj-fzf_0.34.0_=E2=86=92_0.37.0?=
Date: Sun, 29 Mar 2026 18:35:29 +0000
Message-ID: <484791.c4150822919@nixpkgs.nixlore.dev>
In-Reply-To: <484791@nixpkgs.nixlore.dev>
References: <484791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484791#issuecomment-4150822919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For updating please see the lower half of this paragraph https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package and  https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions for commiting.
Basically you clone the repo, change the version, i validate the hash, build it once, update that, too and build again or use a tool like nix-update.

I cannot tell you what the patch does it detail. I would try to comprehend what previous updates did.

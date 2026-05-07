From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Thu, 07 May 2026 00:27:08 +0000
Message-ID: <514753.rc3198288635@nixpkgs.nixlore.dev>
In-Reply-To: <514753.patch.53e2a4f555a1@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.patch.53e2a4f555a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3198288635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix

Do we fail if the expression does not match? or is that not feasible here?

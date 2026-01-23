From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: move back to a compiled build
Date: Fri, 23 Jan 2026 10:50:05 +0000
Message-ID: <479617.c3789644141@nixpkgs.nixlore.dev>
In-Reply-To: <479617@nixpkgs.nixlore.dev>
References: <479617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479617#issuecomment-3789644141
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can just --filter opencode deps.
I'll create opencode-desktop's own bun deps in opencode-desktop/package.nix

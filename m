From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.0.11 -> 2.0.13
Date: Thu, 09 Oct 2025 19:21:32 +0000
Message-ID: <450398.c3387207843@nixpkgs.nixlore.dev>
In-Reply-To: <450398@nixpkgs.nixlore.dev>
References: <450398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450398#issuecomment-3387207843
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please reset HEAD to origin/master and run the update script.👀 don't modify hash manually. it will auto create commit message and update hash.

see https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix

If you run update script, it will also update vscode extension's version. Please use update script.

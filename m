From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yap: 7.6.0-unstable-2025-05-23 -> uuuuuutttttttttttttttttttttttttttttttttttttttttttttu-unstable-2025-10-25
Date: Fri, 19 Sep 2025 09:29:54 +0000
Message-ID: <444237.c3311443973@nixpkgs.nixlore.dev>
In-Reply-To: <444237@nixpkgs.nixlore.dev>
References: <444237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444237#issuecomment-3311443973
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This update was made based on information from passthru.updateScript.

https://github.com/NixOS/nixpkgs/blob/469e2b5818b249531e7233c6a7722bd948f62ae8/pkgs/by-name/ya/yap/package.nix#L53

With the updateScript set to use `nix-update-script` the PR is technically correct, it is using the only tag upstream has and the current commit on master branch.

Switching the PR to draft as if it is closed the bot will open another.

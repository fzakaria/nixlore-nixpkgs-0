From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.dupes: init at 0-unstable-2025-10-16
Date: Fri, 17 Oct 2025 09:47:48 +0000
Message-ID: <452876.c3414693310@nixpkgs.nixlore.dev>
In-Reply-To: <452876@nixpkgs.nixlore.dev>
References: <452876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452876#issuecomment-3414693310
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module.

See more in the contributing docs.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖

Also pay attention to the CI

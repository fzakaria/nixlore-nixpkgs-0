From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove deprecated flags in system.autoUpgrade description
Date: Fri, 02 Jan 2026 09:20:14 +0000
Message-ID: <476169.c3704829758@nixpkgs.nixlore.dev>
In-Reply-To: <476169@nixpkgs.nixlore.dev>
References: <476169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476169#issuecomment-3704829758
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module.

See more in the contributing docs.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖

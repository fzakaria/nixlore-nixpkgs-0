From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/datadog-agent: fix runtime directory and upload retrying
Date: Wed, 05 Nov 2025 09:56:03 +0000
Message-ID: <458627.c3490265701@nixpkgs.nixlore.dev>
In-Reply-To: <458627@nixpkgs.nixlore.dev>
References: <458627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458627#issuecomment-3490265701
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module.

See more in the contributing docs.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpencloudOIDCwebfingerproxy: init at 1.0.0
Date: Sat, 08 Nov 2025 19:37:11 +0000
Message-ID: <459819.c3506826332@nixpkgs.nixlore.dev>
In-Reply-To: <459819@nixpkgs.nixlore.dev>
References: <459819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459819#issuecomment-3506826332
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Nixpkgs' title conventions apply to both commits and PRs. You got the commits right, just rename the PR accordingly
2. Regroup your edits into 3 commits: new maintainer -> new package -> new module. Minor edits aren't worth a commit, let alone 4 of them. May `git rebase -i` and `git push --force-with-lease` be with you

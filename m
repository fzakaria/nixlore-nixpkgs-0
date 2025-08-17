From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Sun, 17 Aug 2025 11:55:06 +0000
Message-ID: <434002.r3126308400@nixpkgs.nixlore.dev>
In-Reply-To: <434002@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002#pullrequestreview-3126308400
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice!  I think this PR is very close to a mergeable state.

Please keep only two commits.  The first one being `maintainers: add mannerbund` and the second one being `emacsPackages.eglot-booster: init at 0-unstable-2025-07-16`.

In addition, merge commits like `Merge branch 'NixOS:master' into eglot-booster` are not allowed.  Please use `rebase` to sync instead.

More doc can be found in the step 7 of https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests.

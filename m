From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 11:17:25 +0000
Message-ID: <550500.r4896071469@nixpkgs.nixlore.dev>
In-Reply-To: <550500@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#pullrequestreview-4896071469
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I've been using a similar "run typescript directly with node" workflow in some other repos. I typically also add a "check typescript in CI" step to a linting workflow, too, but that could be a separate PR.

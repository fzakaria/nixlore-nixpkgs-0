From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overturemaps: 0.17.0 -> 0.18.0
Date: Sun, 01 Mar 2026 01:00:56 +0000
Message-ID: <469728.c3978761323@nixpkgs.nixlore.dev>
In-Reply-To: <469728@nixpkgs.nixlore.dev>
References: <469728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469728#issuecomment-3978761323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove the merge commits by running
git reset --hard upstream/master
git cherry-pick 057fb54708594077d0ef3ca0fd339283c93705e5
git push -f

From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad-gooey: apply upstream PR to fix build
Date: Mon, 15 Sep 2025 06:23:42 +0000
Message-ID: <442570.c3290658671@nixpkgs.nixlore.dev>
In-Reply-To: <442570@nixpkgs.nixlore.dev>
References: <442570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442570#issuecomment-3290658671
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could, but as I said, it's an unmerged PR (including its commits) and should be vendored.

See

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

From our guidelines

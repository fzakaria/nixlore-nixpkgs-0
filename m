From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.asap3: init at 3.13.9
Date: Thu, 02 Oct 2025 05:17:06 +0000
Message-ID: <447677.c3359142876@nixpkgs.nixlore.dev>
In-Reply-To: <447677@nixpkgs.nixlore.dev>
References: <447677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447677#issuecomment-3359142876
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, you must squash all your commits: package init should only take two commits
1. new maintainer
2. new package

may `git rebase -i` and `git push --force-with-lease` be with you 🖖

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gridix: init at 3.0.0
Date: Fri, 19 Dec 2025 22:50:18 +0000
Message-ID: <472483.r3600379332@nixpkgs.nixlore.dev>
In-Reply-To: <472483@nixpkgs.nixlore.dev>
References: <472483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472483#pullrequestreview-3600379332
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nice work. now, you'll need to split your maintainer commit into a separate commit and reorder the commits so that it is first, and then your package commit (all of the current commits squashed together) is second.

I have a guide here: https://ethancedwards.com/blog/howto-git-rebase

or you can use https://git-rebase.io/

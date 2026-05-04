From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mockfs: fix build
Date: Mon, 04 May 2026 14:11:37 +0000
Message-ID: <516509.c4371741622@nixpkgs.nixlore.dev>
In-Reply-To: <516509@nixpkgs.nixlore.dev>
References: <516509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516509#issuecomment-4371741622
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package was originally introduced as part of https://github.com/NixOS/nixpkgs/pull/251878 and I can't really tell why. I wouldn't mind removing it, but seeing as it's not broken (as of this PR) I also don't see much reason to drop it just because there hasn't been any recent upstream activity (there are also no open issues/PRs, so maybe it's just "done")

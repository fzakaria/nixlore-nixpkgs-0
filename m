From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 15:51:58 +0000
Message-ID: <553372.c5372152238@nixpkgs.nixlore.dev>
In-Reply-To: <553372@nixpkgs.nixlore.dev>
References: <553372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553372#issuecomment-5372152238
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's get the tests built before merging.

Hope we could get `testers.trivial-builders` build if it won't take too long.

Rebasing this feature branch onto `$(git merge-base <remote master> <remote staging>)` might help.

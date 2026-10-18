From: "conao3" <conao3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosense-cli: init at 1.10.0
Date: Sun, 18 Oct 2026 07:46:02 +0000
Message-ID: <542818.c6247284397@nixpkgs.nixlore.dev>
In-Reply-To: <542818@nixpkgs.nixlore.dev>
References: <542818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542818#issuecomment-6247284397
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[claude] Updated per review:
- Split `maintainers: add conao3` into its own commit.
- Bumped to 1.17.0 (the latest upstream) and rebased onto current master.

Built on x86_64-linux and checked with nixfmt. I have not built on other platforms.

Note: #559590 also adds the same maintainer entry, so whichever merges second will need to drop that commit.

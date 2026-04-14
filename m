From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.5.0 -> 0.35.0
Date: Tue, 14 Apr 2026 17:46:08 +0000
Message-ID: <509106.c4245985851@nixpkgs.nixlore.dev>
In-Reply-To: <509106@nixpkgs.nixlore.dev>
References: <509106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509106#issuecomment-4245985851
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests have finished for all but `x86_64-darwin`

There were 2 test failures on the finished `aarch64-darwin` but we can probably skip them.
1 at least refers to landlock which doesn't apply with darwin.

The result wasn't posted because my token expired but I've updated it :slightly_smiling_face:

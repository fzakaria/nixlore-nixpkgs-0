From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut: 3.70.1 -> 3.70.2-unstable-2026-10-24 (bump Electron to 45)
Date: Sun, 01 Nov 2026 22:29:45 +0000
Message-ID: <578915.c6564842071@nixpkgs.nixlore.dev>
In-Reply-To: <578915@nixpkgs.nixlore.dev>
References: <578915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578915#issuecomment-6564842071
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does this PR depend on the darwin fix?

Because I used it to test the upstream Electron bump PR and see if it builds on all three platforms (affirmative).

> Can we do it without the darwin fix?

Sure.

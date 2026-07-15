From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.2.892 -> 4.2.985; support aarch64
Date: Wed, 15 Jul 2026 19:39:55 +0000
Message-ID: <542335.c4984594473@nixpkgs.nixlore.dev>
In-Reply-To: <542335@nixpkgs.nixlore.dev>
References: <542335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542335#issuecomment-4984594473
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favor of a split for easier review/testing:
1. aarch64-linux first
2. aarch64-darwin stacked on top of (1)

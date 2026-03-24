From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.cirq-core: fix build
Date: Tue, 24 Mar 2026 10:49:40 +0000
Message-ID: <502527.c4117213667@nixpkgs.nixlore.dev>
In-Reply-To: <502527@nixpkgs.nixlore.dev>
References: <502527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502527#issuecomment-4117213667
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Can't reproduce the failures on `x86_64-darwin`
- I don't have an `aarch64-darwin` system to test on, but we're only patching a test file, so I guess it's sufficiently unlikely that this is a regression. Or am I missing something? 🤔

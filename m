From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: move attribute assertions to `meta.problems`
Date: Thu, 10 Dec 2026 21:52:30 +0000
Message-ID: <599529.c7601705796@nixpkgs.nixlore.dev>
In-Reply-To: <599529@nixpkgs.nixlore.dev>
References: <599529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599529#issuecomment-7601705796
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tests.fetchFromBitbucket.withEncodedWhitespaceGit` build failure is not a regression.
See issue #600272
- Issue #600272

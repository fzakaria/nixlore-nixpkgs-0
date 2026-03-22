From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] libarchive: 3.8.4 -> 3.8.6
Date: Sun, 22 Mar 2026 03:01:58 +0000
Message-ID: <501903.r3987292369@nixpkgs.nixlore.dev>
In-Reply-To: <501903@nixpkgs.nixlore.dev>
References: <501903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501903#pullrequestreview-3987292369
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `libarchive` and `libarchive.tests` on x86_64-linux and `libarchive` and `libarchive.tests.cmake` on aarch64-linux. Only failure was the same as #496466 (pre-existing, so seemingly unrelated).

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

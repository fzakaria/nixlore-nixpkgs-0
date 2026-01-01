From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish tests are flaky
Date: Thu, 01 Jan 2026 19:46:31 +0000
Message-ID: <475999.c3704047556@nixpkgs.nixlore.dev>
In-Reply-To: <475999@nixpkgs.nixlore.dev>
References: <475999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475999#issuecomment-3704047556
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin issue is unrelated.

Probably worth reporting to upstream at this point as @adamcstephens [also ran into flaky tests when building 4.3.1 on aarch64-linux](https://github.com/NixOS/nixpkgs/pull/474847#issuecomment-3694951885). Unsure if these were the same test(s) as ran into here, though.

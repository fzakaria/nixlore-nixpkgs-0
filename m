From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql16Packages.pgvecto-rs with gcc.arch set
Date: Thu, 04 Sep 2025 22:45:36 +0000
Message-ID: <433251.c3256106714@nixpkgs.nixlore.dev>
In-Reply-To: <433251@nixpkgs.nixlore.dev>
References: <433251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433251#issuecomment-3256106714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vectorchord 0.5.1 has fixed this issue: https://github.com/tensorchord/VectorChord/releases/tag/0.5.1

We could backport https://github.com/tensorchord/VectorChord/pull/316 to our version of vectorchord.

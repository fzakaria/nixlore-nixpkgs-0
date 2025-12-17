From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vector: 0.51.1 -> 0.52.0
Date: Wed, 17 Dec 2025 23:09:06 +0000
Message-ID: <471678.c3667540731@nixpkgs.nixlore.dev>
In-Reply-To: <471678@nixpkgs.nixlore.dev>
References: <471678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471678#issuecomment-3667540731
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This clickhouse test must be flaky. It passed aarch64 but failed on x86_64 in the master PR.

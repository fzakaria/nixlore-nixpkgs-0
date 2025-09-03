From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Wed, 03 Sep 2025 19:56:27 +0000
Message-ID: <436358.c3250576600@nixpkgs.nixlore.dev>
In-Reply-To: <436358@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#issuecomment-3250576600
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #434086 was rebased on top of this and has also been updated for Gradle 9.1.0-RC-2 (which looks like it will be the final RC)  Note that Gradle 9.1.0 is the first release of Gradle to fully support OpenJDK 25.

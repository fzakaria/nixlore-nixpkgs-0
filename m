From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: Ignore empty_tests_not_leak_in_release_mode
Date: Sat, 26 Jul 2025 16:32:43 +0000
Message-ID: <428634.c3122129152@nixpkgs.nixlore.dev>
In-Reply-To: <428634@nixpkgs.nixlore.dev>
References: <428634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428634#issuecomment-3122129152
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I of course am not sure whether the failing test is actually caused by the nix sandbox or something like that. Either way, the package builds fine for me with this change.

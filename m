From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfinity: 0.2.13 -> 0.2.14
Date: Sun, 27 Jul 2025 09:09:02 +0000
Message-ID: <428663.c3124250141@nixpkgs.nixlore.dev>
In-Reply-To: <428663@nixpkgs.nixlore.dev>
References: <428663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428663#issuecomment-3124250141
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A link to the release notes or changelog should be included in the commit description body, but I see that upstream does not make use of tags and also does not keep a changelog.
For lack of better options, can you add a link to https://github.com/rustfinity/rustfinity/compare/ea9aa4a4ba14e5111e6da9ef4f0d5dda9bb95341...59d180703ed1cb23123ddf8afeb8992e8c8a0509 to the commit description body, to make it easy to check what changed between the versions? (I manually picked these commits based on when upstream bumped the crate version).

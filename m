From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable getopt-gnu/posix tests on gnu -> musl cross
Date: Thu, 16 Oct 2025 16:57:00 +0000
Message-ID: <451147.r3345933522@nixpkgs.nixlore.dev>
In-Reply-To: <451147@nixpkgs.nixlore.dev>
References: <451147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451147#pullrequestreview-3345933522
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Something is missing here — if it's a musl POSIX compliance issue, why does it only show up when cross compiling?

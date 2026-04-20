From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Mon, 20 Apr 2026 09:09:39 +0000
Message-ID: <481370.c4279289154@nixpkgs.nixlore.dev>
In-Reply-To: <481370@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#issuecomment-4279289154
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 1.3.4 as suggested by @antonmosich — this version removes the upper beets version bound, so it works with beets 2.8 & 2.9 currently in nixpkgs-unstable. All 147 tests pass.

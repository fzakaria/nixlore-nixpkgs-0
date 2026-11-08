From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Sun, 08 Nov 2026 23:04:46 +0000
Message-ID: <569784.c6728410359@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6728410359
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PTAL, this is now for `0.42.0`.

- Cleanly builds against `master`, as of today
- Applied PR suggestions
- Grouped skipped tests per file, with counters: no file has all of its tests skipped, so no file test file is ignored

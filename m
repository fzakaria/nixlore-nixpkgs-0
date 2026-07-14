From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkroot-utils: init at 0.5.3
Date: Tue, 14 Jul 2026 13:41:30 +0000
Message-ID: <536717.c4969823789@nixpkgs.nixlore.dev>
In-Reply-To: <536717@nixpkgs.nixlore.dev>
References: <536717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536717#issuecomment-4969823789
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the habit of doing fixup commits to not interfere with review comments as much, let me know if you prefer pinging me to squash things at the end or for me to do force pushes.

I also had a loop to rebuild with `--check` for a couple minutes and didn't get a failure even once. So I'm confident we fixed the flakiness.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536717`
Commit: `21928205a89336ec64ce76629e475665ee34defc`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mkroot-utils

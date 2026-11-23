From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Release_schedule?=
Date: Mon, 23 Nov 2026 16:42:23 +0000
Message-ID: <567567.c7107546114@nixpkgs.nixlore.dev>
In-Reply-To: <567567@nixpkgs.nixlore.dev>
References: <567567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567567#issuecomment-7107546114
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next has been merged to master a few hours ago. Branch-off will be performed tomorrow at 18:00 UTC, instead of today, to have some additional time to fix up some NixOS failures.

The next `staging-next` cycle will not make it into 26.11. Make sure to backport staging changes to `staging-26.11` and `staging-next-26.11` respectively.

Breaking changes to `master` are **still restricted** until branch off tomorrow.

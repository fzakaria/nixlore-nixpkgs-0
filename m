From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mercurial: 7.2.2 -> 7.2.6, fix passthru tests
Date: Fri, 04 Dec 2026 21:42:21 +0000
Message-ID: <597308.c7425033451@nixpkgs.nixlore.dev>
In-Reply-To: <597308@nixpkgs.nixlore.dev>
References: <597308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597308#issuecomment-7425033451
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by https://github.com/NixOS/nixpkgs/pull/597676, rebasing the version bump on staging. I'll put the test fixes later on master, since staging also toggles `pyproject`, which seems to break other things there.

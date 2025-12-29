From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_hunspellDicts.th=5FTH:_0-unstable-2025-23_?= =?utf-8?q?=E2=86=92_0-unstable-2025-12-29?=
Date: Mon, 29 Dec 2025 09:30:19 +0000
Message-ID: <474992.c3695969970@nixpkgs.nixlore.dev>
In-Reply-To: <474992@nixpkgs.nixlore.dev>
References: <474992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474992#issuecomment-3695969970
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you write `hunspell` instead of `hunspellDicts`? If you don't write the attribute path correctly, ofborg won't build it and reviewers have to build it themselves.

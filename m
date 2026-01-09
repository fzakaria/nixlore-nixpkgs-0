From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect_dark: 0-unstable-2025-12-20 -> 0-unstable-2026-01-07
Date: Fri, 09 Jan 2026 09:02:34 +0000
Message-ID: <478329.c3727923747@nixpkgs.nixlore.dev>
In-Reply-To: <478329@nixpkgs.nixlore.dev>
References: <478329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478329#issuecomment-3727923747
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.
This contains 2 PR (https://github.com/fgsfdsfgs/perfect_dark/issues/673 https://github.com/fgsfdsfgs/perfect_dark/pull/687) and a bugfix https://github.com/fgsfdsfgs/perfect_dark/commit/425b51e51c9e00bec79839ffcc4b5be305f771a3 .

This changes the settings and default keyboard bindings and adds a build fix for SDL<2.0.16.

Game works fine, tested one level.

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Wed, 14 Jan 2026 21:32:15 +0000
Message-ID: <447403.c3751809989@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#issuecomment-3751809989
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we merge this PR this time after sufficient approval, since there has not really been any activity here?

Seeing as no one seems to be objecting, I'm happy to re-review and merge once rebased.

FYI #480141 is also pulling in the new nixd linting rules into our ci-pinned nixpkgs, although it looks like we'll be disabling them at first to avoid a treewide cleanup.

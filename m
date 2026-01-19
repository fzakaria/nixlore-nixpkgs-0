From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rathole: 0.5.0-unstable-2024-06-06 -> 0.5.0-unstable-2025-07-29
Date: Mon, 19 Jan 2026 11:54:07 +0000
Message-ID: <481598.c3767955745@nixpkgs.nixlore.dev>
In-Reply-To: <481598@nixpkgs.nixlore.dev>
References: <481598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481598#issuecomment-3767955745
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Recently maintainers seem to be more active, so that's reassuring at least. Hopefully we can ping them to make a release soon.

Yes, it seems like it is going forward again now. The dev branch now includes a 0.6.0-beta which uses rust 1.92, hopefully also the other currently open PRs will get merged at some point in the nearer future.

Regarding the 0.6.0-beta, I haven't completely figured out what development states can/should be referenced by nixpkgs, for example would it be okay to release this unstable `dev` changes to `nixos-unstable`? Or should we wait for these changes to appear in the upstream master?

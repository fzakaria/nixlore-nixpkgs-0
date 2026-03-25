From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Wed, 25 Mar 2026 14:06:57 +0000
Message-ID: <481370.c4126890778@nixpkgs.nixlore.dev>
In-Reply-To: <481370@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#issuecomment-4126890778
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm a ci check is failing https://github.com/NixOS/nixpkgs/actions/runs/22924636258/job/66531835621?pr=481370
This looks like a failure of the runner while checking out the repository and not a problem with the PR.

Restarting the CI would likely succeed (even if now it might require rebasing it again to merge)

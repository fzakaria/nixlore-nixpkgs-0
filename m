From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: 1.91.4 -> 1.92.3
Date: Mon, 22 Sep 2025 17:18:34 +0000
Message-ID: <444588.c3320291710@nixpkgs.nixlore.dev>
In-Reply-To: <444588@nixpkgs.nixlore.dev>
References: <444588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444588#issuecomment-3320291710
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> imgui has had api changes, no idea yet what packages are affected.

Neighbour projects like implot and imnodes are probably fixed by updating them too. The CI label so far says <100 rebuilds, not 400, I guess that's good news:)

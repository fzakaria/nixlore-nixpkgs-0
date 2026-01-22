From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 22 Jan 2026 20:28:08 +0000
Message-ID: <480141.c3786550274@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3786550274
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize the rest of @NixOS/nixpkgs-ci wasn't initially pinged for review, because the treewide change touched too many files leading to too many reviewer requests.

Regardless, I'm going to merge this now, to avoid @dyegoaurelio needing to rebase for merge conflicts again.

I expect the backport will need to be done manually, as the treewide reformat will likely be different on 25.11.

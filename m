From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draupnir: include missed file, fix tests flow
Date: Tue, 01 Sep 2026 03:29:11 +0000
Message-ID: <558283.c5488467644@nixpkgs.nixlore.dev>
In-Reply-To: <558283@nixpkgs.nixlore.dev>
References: <558283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558283#issuecomment-5488467644
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped Draupnir to node 26, it seems to run under NixOS tests as node24 did, despite upstream hitting snags in their testing stack. I'll look into contributing fixes upstream in order to advance upstream's preview goal of node26 as we're just over a month away from end of support for Node24.

Would it be possible to get this tested?

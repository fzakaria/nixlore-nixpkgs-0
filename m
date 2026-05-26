From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-floorplan-plugin: 0.9.1 -> 0.9.2
Date: Tue, 26 May 2026 23:41:47 +0000
Message-ID: <524625.c4549952585@nixpkgs.nixlore.dev>
In-Reply-To: <524625@nixpkgs.nixlore.dev>
References: <524625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524625#issuecomment-4549952585
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this for now, v0.9.2 is marked as incompatible with netbox 4.5.x. I tested it on my local instance and NetBox refuses to activate it.

When the update for 4.6 (an [automatic one](https://github.com/NixOS/nixpkgs/pull/518557) is apparently pending) is merged, this PR will be reopened & rebased.

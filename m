From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Mon, 16 Feb 2026 01:26:36 +0000
Message-ID: <490383.r3806174574@nixpkgs.nixlore.dev>
In-Reply-To: <490383@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#pullrequestreview-3806174574
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Happy for this change since it removes the need for us to maintain both aarch and x86 sources and of course gets us building from source directly. However due to the nature and complexity of the `buildPhase` alone I would prefer the author of such a change to also come on as a maintainer.

None the less, I'm for this.

Reviewed-by: kashw2 <kashw2@users.noreply.github.com>

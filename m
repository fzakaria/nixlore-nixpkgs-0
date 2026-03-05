From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment.pointerCursor: init module
Date: Thu, 05 Mar 2026 17:12:39 +0000
Message-ID: <496672.r3898250252@nixpkgs.nixlore.dev>
In-Reply-To: <496672@nixpkgs.nixlore.dev>
References: <496672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496672#pullrequestreview-3898250252
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it's appropriate to have a module to configure this system-wide, and I feel this may encroach on the purview of the desktop environments' maintainers. Particularly, I am worried that this will break the default cursor expectations of desktop environments.

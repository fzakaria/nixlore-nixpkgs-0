From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 50.4 -> 51.0
Date: Sun, 04 Oct 2026 14:31:04 +0000
Message-ID: <559510.c5981077161@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510#issuecomment-5981077161
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be bad for rebuilds. We have all x86_64-linux binaries for this branch in cache.nixos.org currently...

I was planning on doing that only once briefly before the actual merge as that would resolve the current merge conflict. If we don't start another Hydra eval afterwards, that would be fine, wouldn't it?

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: intersect given and available `meta.platforms`
Date: Sun, 02 Nov 2025 11:33:15 +0000
Message-ID: <457308.c3477886879@nixpkgs.nixlore.dev>
In-Reply-To: <457308@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308#issuecomment-3477886879
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, seems that non-overridable passthrus are more complicated. I'll remove that commit and leave only the meta part

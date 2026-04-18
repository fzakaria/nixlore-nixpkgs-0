From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_580: add missing 580 top-level entry
Date: Sat, 18 Apr 2026 09:35:44 +0000
Message-ID: <505263.c4273346027@nixpkgs.nixlore.dev>
In-Reply-To: <505263@nixpkgs.nixlore.dev>
References: <505263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505263#issuecomment-4273346027
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 For me personally it makes sense rather than having 2 ways of selecting drivers that need to be kept in sync (and don't work in NixOS in the case of the `*_open` aliases).

But I'm not entirely sure how to gauge support/gather feedback on such a change.

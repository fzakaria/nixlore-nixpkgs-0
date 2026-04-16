From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hickory-dns: 0.25.2 -> 0.26.0, enable features and tests
Date: Thu, 16 Apr 2026 17:58:52 +0000
Message-ID: <510644.c4262308595@nixpkgs.nixlore.dev>
In-Reply-To: <510644@nixpkgs.nixlore.dev>
References: <510644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510644#issuecomment-4262308595
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to use this as a forwarding resolver for my homelab, but without the features I couldn't enable TLS encrypted connections to upstream resolvers. I went ahead and enabled them all, as I think they're also necessary for serving encrypted connections too.

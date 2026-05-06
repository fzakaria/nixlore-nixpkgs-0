From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Wed, 06 May 2026 04:12:56 +0000
Message-ID: <512623.c4385029306@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4385029306
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ejiektpobehuk I only saw your comment today after @samestep posted their comment. I've updated the commit with the new hash, but good idea about `lib.fakeHash` for the future.

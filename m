From: "hlad" <hlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gajim: no Jingle detected (no voip calls)
Date: Tue, 07 Apr 2026 12:34:58 +0000
Message-ID: <507343.c4198978191@nixpkgs.nixlore.dev>
In-Reply-To: <507343@nixpkgs.nixlore.dev>
References: <507343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507343#issuecomment-4198978191
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jingle A/V calls where dropped in 2.0.0:

> Both Gajim’s Jingle File Transfer (direct peer-to-peer file transfers) and audio/video call implementations haven’t seen a maintainer for a long time. This lack of maintenance lead to what is called “bit-rot” in tech jargon, meaning these features stopped working properly over time. We decided to hide and disable both features until they have been reimplemented properly.

https://gajim.org/posts/2025-02-28-gajim-2.0.0-released/

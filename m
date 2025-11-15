From: "ZenIsBestWolf" <ZenIsBestWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sat, 15 Nov 2025 17:24:46 +0000
Message-ID: <459868.c3536696100@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-3536696100
X-GitHub-Login: ZenIsBestWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented the major feedback requested from reviewers, so this should be good to go (or at least for another round of reviews).

The only thing I may want to change/ask to clarify: I removed the `meta` tag from the `opencvsharp` definition now that it is not a dedicated package. Was this appropriate to do, or should I re-add it?

I also just re-requested the reviews since I assume that will reset notifications.

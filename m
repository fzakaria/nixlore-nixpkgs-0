From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gajim, nbxmpp, omemo-dr: update upstream repository
Date: Mon, 21 Sep 2026 11:37:43 +0000
Message-ID: <565492.r5266120672@nixpkgs.nixlore.dev>
In-Reply-To: <565492@nixpkgs.nixlore.dev>
References: <565492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565492#pullrequestreview-5266120672
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd break each change into a separate commit.

Also, `python3Packages.omemo-dr` points to the same dev.gajim.org instance.

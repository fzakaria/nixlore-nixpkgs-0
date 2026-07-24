From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smfh: 1.6 -> 1.7
Date: Fri, 24 Jul 2026 12:54:09 +0000
Message-ID: <545118.c5070053981@nixpkgs.nixlore.dev>
In-Reply-To: <545118@nixpkgs.nixlore.dev>
References: <545118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545118#issuecomment-5070053981
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable branch is not affected by this bug as it was dormant in 1.5 and surfaced only after some correctness-focused changes in 1.6. While both 1.6 and 1.7 bring some nice improvements, I don't think a backport is urgently necessary. We can do it after collecting some feedback from 1.7, though.

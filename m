From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: unpin gradle and openjdk
Date: Wed, 05 Nov 2025 07:24:54 +0000
Message-ID: <458546.r3420229072@nixpkgs.nixlore.dev>
In-Reply-To: <458546@nixpkgs.nixlore.dev>
References: <458546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458546#pullrequestreview-3420229072
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the work. I think that it would be useful to merge this before 25.11 even if the upstream PRs are not merged. To that end, changing the URLs of patches to something that cannot change should be sufficient.

BTW I think that PRs could change even after being merged so relying on diffs of the whole PR is never reliable. See my comments in the code.

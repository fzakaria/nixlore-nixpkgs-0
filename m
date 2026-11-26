From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.23 -> 2.7.10
Date: Thu, 26 Nov 2026 16:42:35 +0000
Message-ID: <586561.r6077724171@nixpkgs.nixlore.dev>
In-Reply-To: <586561@nixpkgs.nixlore.dev>
References: <586561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586561#pullrequestreview-6077724171
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Given this is a breaking change, it should get a changelog entry.

I'm slightly surprised that the PR description notes a test failed, but AFAICS doesn't provide any indication about what test failed or why. That also warrants some investigation before this can be merged.

I've not performed any testing, but subject to the above two comments, I expect this is entirely fine to merge.

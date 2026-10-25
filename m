From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Sun, 25 Oct 2026 17:20:38 +0000
Message-ID: <576276.r5644324421@nixpkgs.nixlore.dev>
In-Reply-To: <576276@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#pullrequestreview-5644324421
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Our pandoc isn't new enough to include <https://github.com/jgm/pandoc/commit/c73a35a2e7ed1144132f1e533b4f0ae4c3648143>, so we'd need to revert the relevant commit in apostrophe for now.

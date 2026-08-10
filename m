From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] archon-lite: 9.4.36 -> 9.5.0
Date: Mon, 10 Aug 2026 17:41:47 +0000
Message-ID: <550958.r4899466260@nixpkgs.nixlore.dev>
In-Reply-To: <550958@nixpkgs.nixlore.dev>
References: <550958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550958#pullrequestreview-4899466260
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff checks out as the necessary differences between stable channel release and the packaging changes made on the unstable channel. Sadly it seems we will need to follow through with the manual backports for this until 26.11, but it shouldn't be too many version bumps if one dares hope.

Reviewed-by: hekazu <hekazu@users.noreply.github.com>

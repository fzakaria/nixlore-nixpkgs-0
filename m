From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] x2t: update to 9.1.0
Date: Sun, 16 Nov 2025 17:04:03 +0000
Message-ID: <462253.r3470299146@nixpkgs.nixlore.dev>
In-Reply-To: <462253@nixpkgs.nixlore.dev>
References: <462253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462253#pullrequestreview-3470299146
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine to me, but did not test - maybe it would be beneficial for the future to add assertions which compare the commit id's form the fetchFromGitHub expressions with them from their python scripts. Maybe at some point this could lead to an update script.

Reviewed-by: MarcelCoding <MarcelCoding@users.noreply.github.com>

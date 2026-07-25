From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix test expectations for the reload options
Date: Sat, 25 Jul 2026 20:32:28 +0000
Message-ID: <545732.r4780123246@nixpkgs.nixlore.dev>
In-Reply-To: <545732@nixpkgs.nixlore.dev>
References: <545732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545732#pullrequestreview-4780123246
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran test the eval test (not nixos), please make sure this actually finally fixes the tests & works, before merging this please.... We don't want to break module ecosystems to the point they have to bend their foots around to fixing/reverting this.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>

From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] virtualbox: fix 3D acceleration
Date: Wed, 20 Aug 2025 17:12:50 +0000
Message-ID: <432856.r3137560653@nixpkgs.nixlore.dev>
In-Reply-To: <432856@nixpkgs.nixlore.dev>
References: <432856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432856#pullrequestreview-3137560653
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just tested with NixOS 25.05 as host and guest, with Plasma 6 as guest: With this pull request, all plasma6 desktop effects are available (only a few are available without this pull request).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

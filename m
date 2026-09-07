From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: skip documentation tests
Date: Mon, 07 Sep 2026 06:33:07 +0000
Message-ID: <560020.r5128724107@nixpkgs.nixlore.dev>
In-Reply-To: <560020@nixpkgs.nixlore.dev>
References: <560020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560020#pullrequestreview-5128724107
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this fixes the builds for the proposed Ceph 20.2.4, as well as all of its tests. I have not tested the current version, but I don't see any foresee any problems there either.

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: Fix for functors with no `wrapped` attr
Date: Thu, 08 Jan 2026 14:44:41 +0000
Message-ID: <476219.r3639684313@nixpkgs.nixlore.dev>
In-Reply-To: <476219@nixpkgs.nixlore.dev>
References: <476219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476219#pullrequestreview-3639684313
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The change seems lgtm overall.

The test may need an update. And if there is no need i'd like to keep the semantics of `payload` as is.

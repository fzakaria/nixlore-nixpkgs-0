From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.1 -> 0.5.2
Date: Sat, 10 Jan 2026 18:21:52 +0000
Message-ID: <478759.c3733340949@nixpkgs.nixlore.dev>
In-Reply-To: <478759@nixpkgs.nixlore.dev>
References: <478759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478759#issuecomment-3733340949
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be a good time to also update `buildFeatures` to match upstream and to fix #474916

im currently in talks with the devs if the custom rocksdb is needed. if not it might be possible to remove the whole thing, after which we could just use the default features

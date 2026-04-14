From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: Fix for functors with no `wrapped` attr
Date: Tue, 14 Apr 2026 07:15:31 +0000
Message-ID: <476219.c4241951258@nixpkgs.nixlore.dev>
In-Reply-To: <476219@nixpkgs.nixlore.dev>
References: <476219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476219#issuecomment-4241951258
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@notalltim while this change can stand on its own, may i still ask what your downstream usage of it looks like?
Because i think intended usage might differ, and (hope) not many people are using this function manually rather that through the module system.

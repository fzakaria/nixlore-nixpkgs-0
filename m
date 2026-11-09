From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: fix build with system libraries
Date: Mon, 09 Nov 2026 03:24:59 +0000
Message-ID: <585196.r5821337042@nixpkgs.nixlore.dev>
In-Reply-To: <585196@nixpkgs.nixlore.dev>
References: <585196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585196#pullrequestreview-5821337042
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [x] ldd shows new deps
- [x] runs post-build (`goose configure` until it made a web request) 

Thanks!

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>

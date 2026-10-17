From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: fix build
Date: Sat, 17 Oct 2026 22:52:19 +0000
Message-ID: <575273.r5560489832@nixpkgs.nixlore.dev>
In-Reply-To: <575273@nixpkgs.nixlore.dev>
References: <575273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575273#pullrequestreview-5560489832
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested that:
- the build succeeds (and does not succeed on master)
- the generated wrapping shell code seems valid

I did not have an opportunity to actually sync something.

Reviewed-by: lucc <lucc@users.noreply.github.com>

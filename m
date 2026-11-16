From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron: fix Darwin build
Date: Mon, 16 Nov 2026 13:28:40 +0000
Message-ID: <574126.r5920758640@nixpkgs.nixlore.dev>
In-Reply-To: <574126@nixpkgs.nixlore.dev>
References: <574126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574126#pullrequestreview-5920758640
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've built it on `aarch64-darwin` mac. Binaries `fcron` and `fcrontab` work, although I haven't checked an actual functionality. I assume it works.

Patch looks decent, no upstream responce yet.

I believe it should be merged for #584347

Reviewed-by: Gordon01 <Gordon01@users.noreply.github.com>

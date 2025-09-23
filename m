From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron: fix LLVM 21+ build by backporting patch
Date: Tue, 23 Sep 2025 02:17:43 +0000
Message-ID: <445370.r3255822169@nixpkgs.nixlore.dev>
In-Reply-To: <445370@nixpkgs.nixlore.dev>
References: <445370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445370#pullrequestreview-3255822169
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Validated the hash and the patch, but did not attempt to actually build `electron-source`.

As `chromium` maintainer this looks good to me now, thanks :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>

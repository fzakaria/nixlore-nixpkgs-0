From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Mon, 28 Sep 2026 15:27:48 +0000
Message-ID: <562711.c5873174322@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-5873174322
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks to @karol-broda's patch rhythia now works!!!! tested on `aarch64-linux` and soon on `x86_64-linux` (should work though, the patch has nothing platform-specific)

still not sure when 0.2 is releasing, when I get back from nixcon I might move this back to 0.1.2 for the time being

I'll also port over @ungeskriptet's old client PR as `rhythia-legacy` if they stay silent, although I'd be happy to add them as a maintainer to both packages if that's something they want

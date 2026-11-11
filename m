From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onetbb
Date: Wed, 11 Nov 2026 09:05:13 +0000
Message-ID: <575963.c6791724004@nixpkgs.nixlore.dev>
In-Reply-To: <575963@nixpkgs.nixlore.dev>
References: <575963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575963#issuecomment-6791724004
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uxlfoundation/oneTBB/blob/f0d4aba544ab15d7d3d5937aad314b538dd90672/test/tbb/test_mutex.cpp#L43
Might be related to https://www.phoronix.com/news/Intel-TSX-Off-New-Microcode https://www.intel.com/content/www/us/en/support/articles/000059422/processors.html

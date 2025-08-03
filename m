From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd-calibration
Date: Sun, 03 Aug 2025 16:26:28 +0000
Message-ID: <430685.c3148533174@nixpkgs.nixlore.dev>
In-Reply-To: <430685@nixpkgs.nixlore.dev>
References: <430685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430685#issuecomment-3148533174
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the context @norpol - super useful!

i just ran a gc and now a few of my systems won't build... presumably because they enable unfree firmware... so if there isn't an obvious solution i think we should consider the revert that you suggest

From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 26 Feb 2026 01:28:55 +0000
Message-ID: <479368.c3963317144@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3963317144
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may mean that old releases can be downloaded in the future, and hopefully keeping older launchers functional: https://x.com/slikey/status/2024113514869071991

Biggest thing for most NixOS users I'd assume and the reason why I mentioned this in one of my earlier comments on this thread is that them removing downloads for older launchers means system-wide build failures for people who want to test some older build of their system that includes Hytale, though I suppose most users savvy enough to even do that in the first place will know to temp remove it from their config or similar to fix the issue.

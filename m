From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.groq: 0.31.0 -> 0.31.1
Date: Sat, 06 Sep 2025 17:41:20 +0000
Message-ID: <440665.c3262759285@nixpkgs.nixlore.dev>
In-Reply-To: <440665@nixpkgs.nixlore.dev>
References: <440665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440665#issuecomment-3262759285
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff FYI `lacus` build failures are due to `python3Packages.playwrightCapture` and `python3Packages.playwright-stealth` being too old.

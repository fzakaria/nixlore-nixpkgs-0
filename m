From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscreen: 1.3.0 -> 1.4.0
Date: Sun, 17 May 2026 20:00:22 +0000
Message-ID: <520316.c4472334316@nixpkgs.nixlore.dev>
In-Reply-To: <520316@nixpkgs.nixlore.dev>
References: <520316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520316#issuecomment-4472334316
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add `xcbuild` as a darwin-only native dependency to fix the x86_64-darwin build.

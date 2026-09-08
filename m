From: "kabiroberai" <kabiroberai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Tue, 08 Sep 2026 23:14:26 +0000
Message-ID: <548520.c5593160071@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#issuecomment-5593160071
X-GitHub-Login: kabiroberai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xtool maintainer here, can confirm it builds fine with Swift 6.2 (albeit somewhat incidentally, since indeed I'm not testing 6.2 on CI right now). I was going to up the swift-tools-version to 6.3 but will hold off until Nix updates from 6.2.4 -> 6.3. Excited to see this, thanks for the work @ap-1!

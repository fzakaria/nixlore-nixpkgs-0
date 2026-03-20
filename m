From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ddgs: 9.10.0 -> 9.11.4; primp: re-init at 1.1.3
Date: Fri, 20 Mar 2026 20:50:46 +0000
Message-ID: <496738.c4100884243@nixpkgs.nixlore.dev>
In-Reply-To: <496738@nixpkgs.nixlore.dev>
References: <496738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496738#issuecomment-4100884243
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will mark this PR ready for review. Tho, I could not run the nixpkgs-review on `aarch64-linux`. The build always hangs up after trying to rebuild `triton-llvm`, which is not a dependency of either of the packages updated here.

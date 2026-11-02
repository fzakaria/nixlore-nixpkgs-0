From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: make patch unconditional
Date: Mon, 02 Nov 2026 17:57:04 +0000
Message-ID: <581119.c6584346088@nixpkgs.nixlore.dev>
In-Reply-To: <581119@nixpkgs.nixlore.dev>
References: <581119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581119#issuecomment-6584346088
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank why should the patch be unconditional? for non-loongarch CI to catch a failing patch that applies only to loongarch builds?

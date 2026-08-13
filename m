From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat2: pin ffmpeg_8
Date: Thu, 13 Aug 2026 15:38:57 +0000
Message-ID: <552289.r4928837752@nixpkgs.nixlore.dev>
In-Reply-To: <552289@nixpkgs.nixlore.dev>
References: <552289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552289#pullrequestreview-4928837752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this warrants pinning ffmpeg_8. I think it's just the test code that needs to be updated, so why don't we disable that one test?

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: use ffmpeg 8
Date: Wed, 15 Jul 2026 07:19:37 +0000
Message-ID: <542089.c4977920669@nixpkgs.nixlore.dev>
In-Reply-To: <542089@nixpkgs.nixlore.dev>
References: <542089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542089#issuecomment-4977920669
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Br1ght0ne, I'm not opposed to merging this PR, but I'd like to know if you've had enough time to test Audacity before merging, since the PR was merely opened one hour ago. Also, I think you're supposed to wait longer for us, the maintainers, to give our feedback before merging:

https://github.com/NixOS/nixpkgs/blob/09e65057e79e423fc0fcdb44d1709ed65b8a6960/maintainers/README.md?plain=1#L16-L17

All in all, it would be good to avoid repeating the situation in #541327, where the package wouldn't even build...

From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 5.1.2 -> 5.2.0, various fixes
Date: Fri, 24 Jul 2026 21:41:28 +0000
Message-ID: <541752.c5074688925@nixpkgs.nixlore.dev>
In-Reply-To: <541752@nixpkgs.nixlore.dev>
References: <541752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541752#issuecomment-5074688925
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I don't mean to spam but I'm not sure how best to do this. I posted a comment here https://github.com/NixOS/nixpkgs/issues/530702 that I was still having the HIP rendering crash issue, but I've also realised I'm also suffering from the Vulkan crash as well after this PR, which I was not experiencing before upgrading.

Framework 16, x86_64, RX 7700S, Radeon 780M.

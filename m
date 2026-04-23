From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.36 -> LTS 24.38
Date: Thu, 23 Apr 2026 09:34:51 +0000
Message-ID: <510883.c4303313125@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883#issuecomment-4303313125
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next timing is unfortunate as this branch is basically ready. It would be nice to merge https://github.com/NixOS/nixpkgs/pull/507578 before scheduling the next eval. I'm currently running a test build to confirm it's okay after which I'll undraft it. 

Before merging that I'm going to think about whether we can merge this "blind" as is and look at regressions on staging/staging-next…

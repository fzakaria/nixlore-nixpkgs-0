From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/eval: upload maintainer list of all packages as artifact
Date: Fri, 31 Oct 2025 10:03:39 +0000
Message-ID: <456965.c3472257480@nixpkgs.nixlore.dev>
In-Reply-To: <456965@nixpkgs.nixlore.dev>
References: <456965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456965#issuecomment-3472257480
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in the test org for the merge queue as well. I intend to merge this later today, because my local stack based on this grows - and some of these changes can only be tested in a meaningful way with these artifacts already present in the Nixpkgs repo. I consider these changes here uncontroversial in principle, because no change in CI behavior should be introduced at this stage. I'd still appreciate post-merge reviews, though!

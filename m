From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: infinite recursion when passing a function to nixpkgs' config arg
Date: Fri, 31 Oct 2025 21:54:42 +0000
Message-ID: <456994.c3475003896@nixpkgs.nixlore.dev>
In-Reply-To: <456994@nixpkgs.nixlore.dev>
References: <456994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456994#issuecomment-3475003896
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed by #457338.

@me-and I do like the PR you have to provide `lib` as an argument and would like to see that merged, but I’m closing this issue since the breakage has been addressed through a revert. Thank you for reporting it!

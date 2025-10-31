From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 10:43:31 +0000
Message-ID: <457204.r3403642532@nixpkgs.nixlore.dev>
In-Reply-To: <457204@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#pullrequestreview-3403642532
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which of these will be your entry-point? Please document via code comment who is using that with a link to the upstream repo/code.

Otherwise we have no chance dealing with this in case we (need to) break it in the future.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: handle missing packages
Date: Mon, 01 Sep 2025 16:37:30 +0000
Message-ID: <439198.c3242894521@nixpkgs.nixlore.dev>
In-Reply-To: <439198@nixpkgs.nixlore.dev>
References: <439198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439198#issuecomment-3242894521
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI for staging-next is fixed: https://github.com/NixOS/nixpkgs/actions/runs/17382924267/job/49344392876?pr=438642

Indeed the `compare` step runs ~10 secs faster.

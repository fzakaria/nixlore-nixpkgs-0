From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0.0.1-unstable-2025-10-22 -> 0.0.1-unstable-2025-10-26
Date: Sun, 26 Oct 2025 09:25:30 +0000
Message-ID: <455732.c3448257981@nixpkgs.nixlore.dev>
In-Reply-To: <455732@nixpkgs.nixlore.dev>
References: <455732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455732#issuecomment-3448257981
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to fix Darwin (which has been [broken for a while](https://hydra.nixos.org/job/nixpkgs/trunk/servo.aarch64-darwin)) in https://github.com/NixOS/nixpkgs/pull/455758 by building with clang, ~~which [seems to be working](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/18815645542/job/53683554060#step:6:3383), so far.~~

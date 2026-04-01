From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 01 Apr 2026 23:07:29 +0000
Message-ID: <504935.c4173483941@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4173483941
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @NixOS/cuda-maintainers team is still discussing whether to introduce a warning in preps for maybe-enforcing the "global `cudaSupport`", as previously discussed in (https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2482784002, https://github.com/NixOS/nixpkgs/pull/457338, and https://github.com/NixOS/nixpkgs/pull/456908/changes/c24aef66d0d13cd950e74997eff95aa2b2f64b98). Aside from that we haven't identified any blockers. We will not be bumping the default to cuda13 in this release cycle.

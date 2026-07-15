From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_22: pick patch for selectiondag freeze condition miscompile
Date: Wed, 15 Jul 2026 15:00:51 +0000
Message-ID: <542255.c4982064710@nixpkgs.nixlore.dev>
In-Reply-To: <542255@nixpkgs.nixlore.dev>
References: <542255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542255#issuecomment-4982064710
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as per [#542049 (comment)](https://github.com/NixOS/nixpkgs/pull/542049#discussion_r3586948456), we also added a comment about backporting to older versions (18-20). we may not be the ones to do that backport (struggling with time and energy atm, and we only picked this up because we needed the 21 fix for staging-next and someone had to do it quickly), but it should probably be done at some point.

Or we drop them :)

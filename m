From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsdvd: 0.17 -> 0.21; enable on darwin
Date: Fri, 13 Nov 2026 21:49:00 +0000
Message-ID: <584774.rc4569034164@nixpkgs.nixlore.dev>
In-Reply-To: <584774.patch.0c37656ed610@nixpkgs.nixlore.dev>
References: <584774@nixpkgs.nixlore.dev> <584774.patch.0c37656ed610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584774#discussion_r4569034164
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsdvd/fix-clang-build.patch b/pkgs/by-name/ls/lsdvd/fix-clang-build.patch

is the introduction of `static` significant, or would a simple forward declaration suffice?

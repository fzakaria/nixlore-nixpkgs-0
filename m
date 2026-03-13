From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: swap to CMake build to resolve duplicate symbols on aarch64
Date: Fri, 13 Mar 2026 04:53:23 +0000
Message-ID: <499299.c4052647675@nixpkgs.nixlore.dev>
In-Reply-To: <499299@nixpkgs.nixlore.dev>
References: <499299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499299#issuecomment-4052647675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also built `openblas.tests` on both platforms (before that last commit partially reverting this PR).

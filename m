From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scotch: 7.0.9 -> 7.0.10
Date: Wed, 01 Oct 2025 07:54:17 +0000
Message-ID: <447645.r3287977051@nixpkgs.nixlore.dev>
In-Reply-To: <447645@nixpkgs.nixlore.dev>
References: <447645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447645#pullrequestreview-3287977051
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ENABLE_TESTS is still broken with SCOTCH_METIS_PREFIX enabled.
build /test fine with downstream mumps/petsc.

Reviewed-by: qbisi <qbisi@users.noreply.github.com>

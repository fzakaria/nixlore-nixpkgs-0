From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davix: fix for cmake 4
Date: Tue, 14 Oct 2025 17:10:16 +0000
Message-ID: <451783.r3336697365@nixpkgs.nixlore.dev>
In-Reply-To: <451783@nixpkgs.nixlore.dev>
References: <451783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451783#pullrequestreview-3336697365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `fetchpatch` with https://github.com/cern-fts/davix/commit/687d424c9f87888c94d96f3ea010de11ef70cd23 is preferred: https://github.com/NixOS/nixpkgs/issues/445447

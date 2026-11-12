From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mihomo-tui
Date: Thu, 12 Nov 2026 12:48:52 +0000
Message-ID: <587043.c6824048321@nixpkgs.nixlore.dev>
In-Reply-To: <587043@nixpkgs.nixlore.dev>
References: <587043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587043#issuecomment-6824048321
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed on master by [#586347](https://github.com/NixOS/nixpkgs/pull/586347) (merged 2026-11-10), which adds `aws-lc` + `pkg-config` after [#537108](https://github.com/NixOS/nixpkgs/pull/537108) made `AWS_LC_SYS_USE_SYSTEM=1` mandatory for all Rust builds.

Thanks! Sry I missed that one.

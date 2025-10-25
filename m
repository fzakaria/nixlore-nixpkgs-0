From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_github-copilot-cli:_fix_build_by_switching_from?= =?utf-8?q?_buildNpmPackage_to_st=E2=80=A6?=
Date: Sat, 25 Oct 2025 21:47:56 +0000
Message-ID: <455605.c3447788266@nixpkgs.nixlore.dev>
In-Reply-To: <455605@nixpkgs.nixlore.dev>
References: <455605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455605#issuecomment-3447788266
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if I understand correctly, they are shipping the `vendor` in their repository ?

That's correct. Looks like sharp was the last dependency and now they've bundled it directly in the repo

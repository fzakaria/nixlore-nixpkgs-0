From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 01 Apr 2026 15:17:33 +0000
Message-ID: <504935.c4170824669@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4170824669
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However there is an issue with using nim_lk from the pr, so it would be best to have some more people trying to reproduce the issue: [#496960 (comment)](https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4089449005).

This is not a blocker for the nim pr anymore, as it's not fixable because darwin locks it's file access.

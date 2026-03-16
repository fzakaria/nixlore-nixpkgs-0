From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tamarin-prover:_1.10.0_=E2=86=92_1.12.0?=
Date: Mon, 16 Mar 2026 14:52:21 +0000
Message-ID: <498137.c4068251718@nixpkgs.nixlore.dev>
In-Reply-To: <498137@nixpkgs.nixlore.dev>
References: <498137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498137#issuecomment-4068251718
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any thoughts about backporting to 25.11? Personally I’ll appreciate having an up-to-date tamarin…

I agree with backporting. It fits the [changes acceptable for releases](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases): a minor version with new functionality (zoomable graphs) but no breaking changes.

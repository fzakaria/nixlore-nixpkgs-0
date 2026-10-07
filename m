From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_linux:_trivial_builder_clean=E2=80=90ups?=
Date: Wed, 07 Oct 2026 05:06:41 +0000
Message-ID: <571141.c6031335659@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141#issuecomment-6031335659
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, retargeted back :) I wasn’t sure if we’d want to avoid rebuilding every kernel variant on `staging-nixos`, but I suppose the new queue runner should make it safe.

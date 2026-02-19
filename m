From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixtamal:_1.1.1_=E2=86=92_1.1.2?=
Date: Thu, 19 Feb 2026 07:16:30 +0000
Message-ID: <491867.c3925107226@nixpkgs.nixlore.dev>
In-Reply-To: <491867@nixpkgs.nixlore.dev>
References: <491867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491867#issuecomment-3925107226
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl the API changed in a breaking way that I personally needed to make it incompatible with Cmdliner 1.x.

The build is still failing tho not being about to compile `expect` unrelatedly.

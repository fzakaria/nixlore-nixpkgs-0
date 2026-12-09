From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Wed, 09 Dec 2026 02:55:51 +0000
Message-ID: <563157.c7538700487@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7538700487
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinkb mind sharing the changes you're looked at for llvm? I haven't hit that particular issue. 

I believe basing on 23 + fiddling with the patches through the patchFn can get a version through without needing the work of going full self bootstrapped via a 2 phase build. Maybe I'm wrong or something changed on master.

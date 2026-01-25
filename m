From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_walker_0.13.26_=E2=86=92_2.0.0?=
Date: Sun, 25 Jan 2026 19:12:01 +0000
Message-ID: <448779.c3797108782@nixpkgs.nixlore.dev>
In-Reply-To: <448779@nixpkgs.nixlore.dev>
References: <448779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448779#issuecomment-3797108782
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use walker and am interested in maintaining both elephant and walker, but I'm not sure how to package the providers in elephant. Should providers be built by default in the elephant module, and should we build them in the postBuild like in https://github.com/abenz1267/elephant/blob/master/flake.nix?

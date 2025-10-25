From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: fix build with Qt 6.10
Date: Sat, 25 Oct 2025 18:34:40 +0000
Message-ID: <455600.c3447044785@nixpkgs.nixlore.dev>
In-Reply-To: <455600@nixpkgs.nixlore.dev>
References: <455600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455600#issuecomment-3447044785
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `portmod` build failure is unrelated, `python3.13-redbaron` is failing to build so I guess another separate issue should be opened for that one.

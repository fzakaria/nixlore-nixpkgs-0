From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Sat, 02 May 2026 21:36:16 +0000
Message-ID: <455432.c4364772100@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#issuecomment-4364772100
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures from `nixpkgs-review`:
python3.14-accelerate-1.13.0 fails in `pytestCheckPhase`, builds on `master`
chromaprint-1.6.0: known issue on Darwin
kvazaar-2.3.2 also fails on master
python3.13-av-16.1.0: known issue on Darwin

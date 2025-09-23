From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laszip_2: build with autoreconfHook
Date: Tue, 23 Sep 2025 16:28:42 +0000
Message-ID: <445081.c3324753788@nixpkgs.nixlore.dev>
In-Reply-To: <445081@nixpkgs.nixlore.dev>
References: <445081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445081#issuecomment-3324753788
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

laszip_2 use the same upstream source as laszip and it will never get updated, the compatiblilty with cmake v4 or higher is unkonwn.

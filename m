From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laszip_2: build with autoreconfHook
Date: Tue, 23 Sep 2025 23:04:38 +0000
Message-ID: <445081.c3325820988@nixpkgs.nixlore.dev>
In-Reply-To: <445081@nixpkgs.nixlore.dev>
References: <445081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445081#issuecomment-3325820988
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version/source of laszip_2 is frozen. Does cmake v4 has long term backward compatilbilty with version 3.10, so we dont have to change the substitution when upgrading cmake.

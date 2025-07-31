From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Building MSVC software natively
Date: Thu, 31 Jul 2025 10:19:09 +0000
Message-ID: <429679.c3139361734@nixpkgs.nixlore.dev>
In-Reply-To: <429679@nixpkgs.nixlore.dev>
References: <429679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429679#issuecomment-3139361734
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also might be worth it to also package msvc toolchain (NOT SDK) so you have access to cl and stuff in a seperate pr so projects that require it can use it.

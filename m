From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exceptiongroup: fix build on staging
Date: Sat, 07 Feb 2026 11:25:08 +0000
Message-ID: <487915.c3864309798@nixpkgs.nixlore.dev>
In-Reply-To: <487915@nixpkgs.nixlore.dev>
References: <487915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487915#issuecomment-3864309798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CPython fix has only been backported to 3.13 so far, where it was first included in version 3.13.12, so we only need to patch for 3.13 and 3.15+ at the moment.

It wasn't backported to 3.14?

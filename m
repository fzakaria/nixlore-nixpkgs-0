From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: Remove JDK from rpath reference and fix homePath for jdk-no-jcef
Date: Sun, 02 Aug 2026 16:14:53 +0000
Message-ID: <548171.c5159147700@nixpkgs.nixlore.dev>
In-Reply-To: <548171@nixpkgs.nixlore.dev>
References: <548171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548171#issuecomment-5159147700
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What else does it provide?

JBR usually has better gui (wayland) support. 

>  We at the very least still need it to build the source IDEs.

Yes, there are couple packages relying on jbr. We should keep it.

From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: use threaded ntl on darwin but patch to appease linker
Date: Sun, 26 Jul 2026 23:27:17 +0000
Message-ID: <546056.c5085907189@nixpkgs.nixlore.dev>
In-Reply-To: <546056@nixpkgs.nixlore.dev>
References: <546056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546056#issuecomment-5085907189
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally you should upstream your fix, and mention it at https://github.com/sagemath/sage/issues/40898. Perhaps Sage-the-distro should even build NTL with threads these days.

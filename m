From: "jibi" <jibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.10.4 -> 0.11.0
Date: Tue, 01 Sep 2026 08:34:36 +0000
Message-ID: <552081.r5075838299@nixpkgs.nixlore.dev>
In-Reply-To: <552081@nixpkgs.nixlore.dev>
References: <552081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552081#pullrequestreview-5075838299
X-GitHub-Login: jibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I manually cherry picked this commit onto my local nixpkgs and tested it in a project that uses bpf-linker with LLVM 23, I see no regressions.

@NickCao could we merge this?

Reviewed-by: jibi <jibi@users.noreply.github.com>

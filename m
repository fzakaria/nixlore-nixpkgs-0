From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `libcxxhardeningfast` & `libcxxhardeningextensive` hardening flags
Date: Tue, 07 Oct 2025 21:24:05 +0000
Message-ID: <442945.c3378770963@nixpkgs.nixlore.dev>
In-Reply-To: <442945@nixpkgs.nixlore.dev>
References: <442945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442945#issuecomment-3378770963
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect those broke when pie got enabled at the toolchain level. Anyway, looks like you've just merged the pie flag's removal  ;)

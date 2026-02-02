From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass -B to sudo on local builds
Date: Mon, 02 Feb 2026 11:37:54 +0000
Message-ID: <486109.c3834606263@nixpkgs.nixlore.dev>
In-Reply-To: <486109@nixpkgs.nixlore.dev>
References: <486109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486109#issuecomment-3834606263
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In hindsight yes, that would make more sense, although I can't really think of any other args that people might want to pass to `sudo`.

I'll do that in a separate pr

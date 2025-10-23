From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfsam-basic: UncaughtExceptionLogger when Starting Application
Date: Thu, 23 Oct 2025 18:21:17 +0000
Message-ID: <453783.c3438490106@nixpkgs.nixlore.dev>
In-Reply-To: <453783@nixpkgs.nixlore.dev>
References: <453783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453783#issuecomment-3438490106
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue looks similar to the error reported in this comment: [#446319 (comment)](https://github.com/NixOS/nixpkgs/pull/446319#issuecomment-3344332212). I cannot reproduce these errors locally, but I think this is what `emaryn` wanted to fix in [#422289](https://github.com/NixOS/nixpkgs/pull/422289).

Now, that's odd!
`nixpkgs-review pr 446319` builds and works for me just fine, even with the v5.4.0...

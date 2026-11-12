From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: move tests outside of nixos tests into runCommand
Date: Thu, 12 Nov 2026 06:04:17 +0000
Message-ID: <586789.c6816062753@nixpkgs.nixlore.dev>
In-Reply-To: <586789@nixpkgs.nixlore.dev>
References: <586789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586789#issuecomment-6816062753
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built `owi.tests` locally. I am confused why nixpkgs-review ignores them in the above report.

Try `owi.passthru.tests` ?

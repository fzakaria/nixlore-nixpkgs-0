From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: programs embedding CA certificates
Date: Wed, 21 Oct 2026 08:25:27 +0000
Message-ID: <576475.c6311512971@nixpkgs.nixlore.dev>
In-Reply-To: <576475@nixpkgs.nixlore.dev>
References: <576475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576475#issuecomment-6311512971
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With https://github.com/advisories/GHSA-vxcg-jvmf-23hg / https://emudhra.we-have-a-problem.com/ ,

Does CVE-2026-11194 related to this? https://issues.chromium.org/issues/503719488 seems just a Chromium bug.
CVE-2026-111943 and https://bugzilla.mozilla.org/show_bug.cgi?id=2083449 should be linked instead.

https://github.com/NixOS/nixpkgs/issues/576485#issuecomment-6298168764
> (re title: there seem to be several related CVEs, but -11194 doesn't seem to be one of them, so i assume that's a typo of 111943)

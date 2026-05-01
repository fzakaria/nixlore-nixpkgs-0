From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: use structuredAttrs instead of passAsFile in test
Date: Fri, 01 May 2026 23:39:46 +0000
Message-ID: <515389.c4362160767@nixpkgs.nixlore.dev>
In-Reply-To: <515389@nixpkgs.nixlore.dev>
References: <515389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515389#issuecomment-4362160767
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, those failures :)
Already present on master as far as I can see - this PR only affects `treefmt.tests.runNixfmtExample`.

From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.image: 2.20.0 -> 2.20.1
Date: Mon, 07 Sep 2026 14:11:39 +0000
Message-ID: <560841.r5132917692@nixpkgs.nixlore.dev>
In-Reply-To: <560841@nixpkgs.nixlore.dev>
References: <560841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560841#pullrequestreview-5132917692
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Summary:

  PASS                             2806
  FAIL                                0
  XFAIL (expected failure)           35

See the file fntests.log for additional details.

XFAIL items are known bugs or expected failures.
Bug report numbers may be found in the log file:
fntests.log
Please help improve Octave by contributing fixes for them.

43 (of 201) .m files have no tests.
```

CI says it failed because #500186 has not been merged.

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>

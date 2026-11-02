From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.control: 4.2.3 -> 4.3.0
Date: Mon, 02 Nov 2026 20:10:31 +0000
Message-ID: <582382.r5742670971@nixpkgs.nixlore.dev>
In-Reply-To: <582382@nixpkgs.nixlore.dev>
References: <582382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582382#pullrequestreview-5742670971
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Failure Summary:

  ...0-env/share/octave/octave_packages/control-4.3.0/ltimodels.m  pass   33/43
                                                    (reported bug) XFAIL  10

Summary:

  PASS                              406
  FAIL                                0
  XFAIL (reported bug)               10

See the file fntests.log for additional details.

XFAIL items are known bugs or expected failures.
Bug report numbers may be found in the log file:
fntests.log
Please help improve Octave by contributing fixes for them.

253 (of 343) .m files have no tests.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>

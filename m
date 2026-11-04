From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Wed, 04 Nov 2026 22:53:57 +0000
Message-ID: <558201.r5777071273@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#pullrequestreview-5777071273
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry about that. The failures I saw were because my non-Nix test environment was missing an OpenGL thing. The passthru tests passed fine.

```
Summary:

  PASS                            21831
  FAIL                                0

See the file /build/fntests.log for additional details.

0 (of 637) .m files have no tests.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>

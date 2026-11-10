From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher-cli: add missing aws-lc dependency, 0.6.14 -> 0.6.16
Date: Tue, 10 Nov 2026 09:48:01 +0000
Message-ID: <585761.r5839817201@nixpkgs.nixlore.dev>
In-Reply-To: <585761@nixpkgs.nixlore.dev>
References: <585761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585761#pullrequestreview-5839817201
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ZHF: #584347
[Hydra failed builds](https://hydra.nixos.org/build/352352189/step/1/log)

- Diff LGTM
- Fixes build
- The changelog mentions a breaking change, but this is a leaf package, so it should be fine. [v0.6.15](https://github.com/bencherdev/bencher/releases/tag/v0.6.15)

Reviewed-by: mBornand <mBornand@users.noreply.github.com>

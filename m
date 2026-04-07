From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: run upstream test suite
Date: Tue, 07 Apr 2026 04:52:22 +0000
Message-ID: <502029.c4196532847@nixpkgs.nixlore.dev>
In-Reply-To: <502029@nixpkgs.nixlore.dev>
References: <502029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502029#issuecomment-4196532847
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moving to draft, observe odd test failures with `26.2.0` due to:

```
could not determine repo root using path: "github.com/ory/hydra/v2/internal/testhelpers/driver.go"
```

From: "jtrv" <jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reader: install shell completions
Date: Wed, 07 Oct 2026 20:18:54 +0000
Message-ID: <570757.c6046078465@nixpkgs.nixlore.dev>
In-Reply-To: <570757@nixpkgs.nixlore.dev>
References: <570757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570757#issuecomment-6046078465
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `__darwinAllowLocalNetworking = true` in c37cb9e, since `TestFromHTTP` starts an httptest server on localhost. Could the darwin nixpkgs-review be re-run?

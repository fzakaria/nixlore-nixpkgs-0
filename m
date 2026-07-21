From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: adopt
Date: Tue, 21 Jul 2026 03:45:29 +0000
Message-ID: <543750.r4741042823@nixpkgs.nixlore.dev>
In-Reply-To: <543750@nixpkgs.nixlore.dev>
References: <543750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543750#pullrequestreview-4741042823
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since upstream is unmaintained and has [known security vulnerabilities](https://github.com/ybirader/pzip/issues/15) we should remove `pzip` entirely since alternatives exist.

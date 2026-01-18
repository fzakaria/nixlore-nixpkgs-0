From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-dbusmock: 0.36.0 -> 0.37.2
Date: Sun, 18 Jan 2026 19:44:22 +0000
Message-ID: <471043.r3675710885@nixpkgs.nixlore.dev>
In-Reply-To: <471043@nixpkgs.nixlore.dev>
References: <471043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471043#pullrequestreview-3675710885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[Upstream diff](https://github.com/martinpitt/python-dbusmock/compare/0.36.0...0.37.2) looks okay:

- The dependency cleanups in the spec file are not relevant to us.
- I did not find any [uses of iio-sensors-proxy](https://github.com/search?utf8=%E2%9C%93&q=spawn_server_template+iio-sensors-proxy&type=code).

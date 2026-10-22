From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: CA bundles inside wheels, jars and zips
Date: Thu, 22 Oct 2026 12:04:02 +0000
Message-ID: <576542.c6340276041@nixpkgs.nixlore.dev>
In-Reply-To: <576542@nixpkgs.nixlore.dev>
References: <576542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576542#issuecomment-6340276041
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, following feedback I received here https://github.com/NixOS/nixpkgs/pull/577080#issuecomment-6330444646 I've constrained the focus of https://github.com/NixOS/nixpkgs/pull/577080 https://github.com/NixOS/nixpkgs/pull/577133 and https://github.com/NixOS/nixpkgs/pull/577134 to ONLY patch the vendored CA bundle, NOT also the wheel.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: 23.9.2 -> 23.13.5
Date: Sat, 25 Oct 2025 15:06:48 +0000
Message-ID: <455532.c3446823856@nixpkgs.nixlore.dev>
In-Reply-To: <455532@nixpkgs.nixlore.dev>
References: <455532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455532#issuecomment-3446823856
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds succeed on {aarch64,x86_64}-{linux,darwin}, but tests on darwin fail in the sandbox. Probably not a big deal?
https://hercules-ci.com/accounts/github/hercules-ci/derivations/%2Fnix%2Fstore%2Fskj9my2qs14fz03qksllfcczg3ffrvv9-netlify-cli-test.drv/log?via-job=f103adf6-665b-46b4-96c3-053254d46052

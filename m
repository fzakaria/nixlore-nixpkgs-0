From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aliyun-python-sdk-core: use cacert bundle instead of vendored CA file
Date: Wed, 28 Oct 2026 16:50:31 +0000
Message-ID: <577578.r5686431818@nixpkgs.nixlore.dev>
In-Reply-To: <577578@nixpkgs.nixlore.dev>
References: <577578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577578#pullrequestreview-5686431818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/certifi/env.patch to the vendored certifi instead.

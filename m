From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: remove deprecated `stdenv` argument compatibility layer
Date: Fri, 09 Oct 2026 22:57:02 +0000
Message-ID: <570872.c6090672875@nixpkgs.nixlore.dev>
In-Reply-To: <570872@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872#issuecomment-6090672875
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rename the new problem from `buildPythonPackage-attrs-stdenv` to `buildPythonPackage-internal-stdenv` to make it clear that it belongs to the implementation detail.

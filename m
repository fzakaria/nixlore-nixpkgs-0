From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 11:49:46 +0000
Message-ID: <583926.c6795016741@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6795016741
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ewoodbury The stl_wrappers fix works here and both spir64 tests pass on 067fa4a.

Could you still squash the commits? At least the first two need to be one, but IMO squash all three.

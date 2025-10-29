From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: 3.4.0 -> 3.5.0
Date: Wed, 29 Oct 2025 13:31:32 +0000
Message-ID: <455822.c3461538756@nixpkgs.nixlore.dev>
In-Reply-To: <455822@nixpkgs.nixlore.dev>
References: <455822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455822#issuecomment-3461538756
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge any idea how to build `lld` from `triton-llvm`?
It is required here: https://github.com/triton-lang/triton/blob/c3c476f357f1e9768ea4e45aa5c17528449ab9ef/third_party/amd/CMakeLists.txt#L6

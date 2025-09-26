From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libclang: add enableClangToolsExtra flag
Date: Fri, 26 Sep 2025 21:09:14 +0000
Message-ID: <446207.c3340530535@nixpkgs.nixlore.dev>
In-Reply-To: <446207@nixpkgs.nixlore.dev>
References: <446207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446207#issuecomment-3340530535
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Landing the simple flag to turn off clang-tools-extra for now and later trying to upstream proper support for splitting it into a separate project makes the most sense to me.

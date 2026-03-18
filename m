From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.18.0 -> 8.19.0
Date: Wed, 18 Mar 2026 23:06:43 +0000
Message-ID: <499006.c4086162758@nixpkgs.nixlore.dev>
In-Reply-To: <499006@nixpkgs.nixlore.dev>
References: <499006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499006#issuecomment-4086162758
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build all tests except the pycurl one due to a build failure with LLVM for me. It might just be a temporary failure due to high system load, but I don't have another machine to test with. Merging this as is.

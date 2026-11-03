From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polars: 1.42.1 -> 2.1.0, use mold linker
Date: Tue, 03 Nov 2026 03:05:12 +0000
Message-ID: <582022.c6594389012@nixpkgs.nixlore.dev>
In-Reply-To: <582022@nixpkgs.nixlore.dev>
References: <582022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582022#issuecomment-6594389012
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that 2.0 gets a dependency upon networking stuff, so aws-lc is now needed.

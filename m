From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.1 -> 1.27.2
Date: Thu, 08 Oct 2026 16:39:48 +0000
Message-ID: <571792.r5459935922@nixpkgs.nixlore.dev>
In-Reply-To: <571792@nixpkgs.nixlore.dev>
References: <571792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571792#pullrequestreview-5459935922
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://github.com/golang/go/compare/go1.27.1...go1.27.2
pre-announcement: https://groups.google.com/g/golang-announce/c/biAUFfa1XGU/m/7pVTbnGhAAAJ

took a quick skim through the commit list, and it all looks like fairly sane bugfixes. built `go_1_27` and `go_1_27.tests` on all three major platforms, seems fine all around.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

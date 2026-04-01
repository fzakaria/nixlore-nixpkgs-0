From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 8.0.3 -> 8.0.5
Date: Wed, 01 Apr 2026 10:45:32 +0000
Message-ID: <504115.c4169181659@nixpkgs.nixlore.dev>
In-Reply-To: <504115@nixpkgs.nixlore.dev>
References: <504115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504115#issuecomment-4169181659
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @alejo7797, thanks for testing!
I know some of the tests are flaky, and that's one of the reasons testing is disabled by default. I re-ran the build again with checks enabled on two of my machines (both x86_64-linux), and they both were successful. So maybe you can just retry?
Anyway, this doesn't affect the build and functionality.

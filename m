From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciinema-agg: 1.7.0 -> 1.8.1
Date: Mon, 18 May 2026 06:26:16 +0000
Message-ID: <517689.c4474945776@nixpkgs.nixlore.dev>
In-Reply-To: <517689@nixpkgs.nixlore.dev>
References: <517689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517689#issuecomment-4474945776
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok should be fixed now. I had to use `__impureHostDeps` for allowing the fonts directory to be accessible.

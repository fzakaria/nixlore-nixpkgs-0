From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: 0.17.7 -> 0.18.0
Date: Mon, 10 Aug 2026 06:39:17 +0000
Message-ID: <550760.c5236755687@nixpkgs.nixlore.dev>
In-Reply-To: <550760@nixpkgs.nixlore.dev>
References: <550760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550760#issuecomment-5236755687
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, known issue: https://github.com/NixOS/nixpkgs/issues/550879

And looks like this fixes it: #550915 (tested locally and confirmed that it does)

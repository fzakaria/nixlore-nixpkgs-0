From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: don't vendor Python dependencies
Date: Mon, 09 Mar 2026 16:58:56 +0000
Message-ID: <498089.c4025276378@nixpkgs.nixlore.dev>
In-Reply-To: <498089@nixpkgs.nixlore.dev>
References: <498089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498089#issuecomment-4025276378
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I understand what this PR attempts to achieve and why, merging it as-is breaks Anki, which isn't good. Unless you're also willing to do the Python package-set migration yourself, I suggest creating an issue, instead, for better discussion and coordination with maintainers.

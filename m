From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs*: remove http-parser dependency
Date: Thu, 04 Sep 2025 12:50:24 +0000
Message-ID: <439353.c3253551805@nixpkgs.nixlore.dev>
In-Reply-To: <439353@nixpkgs.nixlore.dev>
References: <439353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439353#issuecomment-3253551805
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do we not need [llhttp](https://github.com/nodejs/llhttp)?

see the pr 252068 I linked above and llhttp references in [nodejs](https://github.com/search?q=repo%3Anodejs%2Fnode%20llhttp&type=code)

From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 04:24:22 +0000
Message-ID: <437376.c3226692104@nixpkgs.nixlore.dev>
In-Reply-To: <437376@nixpkgs.nixlore.dev>
References: <437376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437376#issuecomment-3226692104
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or avoid the rebuilds by changing how the removed attrs are dropped?

Not sure what you mean, could you elaborate? I didn't think that this would change any other builds, since I made sure everything stayed in the same place so afaik the inputs should be the same between other packages. Else, I would agree that targeting staging would be better.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m: split man output
Date: Fri, 23 Jan 2026 02:03:49 +0000
Message-ID: <482244.c3787771687@nixpkgs.nixlore.dev>
In-Reply-To: <482244@nixpkgs.nixlore.dev>
References: <482244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482244#issuecomment-3787771687
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin failures seem like a false negative. I just tested the build when the PR is rebased upon branch master, and it succeeded. I think this should be good to go if you are OK with that @toastal .

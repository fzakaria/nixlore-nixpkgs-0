From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.21.1 -> 2.22.0
Date: Mon, 21 Sep 2026 12:09:27 +0000
Message-ID: <565012.c5760244826@nixpkgs.nixlore.dev>
In-Reply-To: <565012@nixpkgs.nixlore.dev>
References: <565012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565012#issuecomment-5760244826
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How / What did you test?

At the PR creation time, only build tested cppcheck itself. Now I've ran `cppcheck --version` (PASS) and built all reverse dependencies with nixpkgs-review (PASS).

> Also I learned the last two checkboxes are not optional please look at the documents and check them off if you done that

Checked.

From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.47.0 -> 1.49.0
Date: Fri, 11 Sep 2026 07:33:04 +0000
Message-ID: <560858.c5631045805@nixpkgs.nixlore.dev>
In-Reply-To: <560858@nixpkgs.nixlore.dev>
References: <560858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560858#issuecomment-5631045805
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, it did build for me. But if it's a race condition, then it makes sense that it builds sometimes and sometimes not. If you still reproduce it, I suggest you to comment about that on https://github.com/aaif-goose/goose/issues/11059, because it got closed supposedly fixing it.

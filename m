From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] quartus-prime-lite.unwrapped: rewrite using exposed passthru attributes
Date: Thu, 06 Aug 2026 17:47:10 +0000
Message-ID: <546323.c5207942860@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323#issuecomment-5207942860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asking for a review from a Quartus maintainer for this PR with a few notes:

Most of the commits are trivial, the only interesting ones are the last 3 commits, which make the expression easier to read (IMO) & override (see last commit's message).

cc @bjornfor @kwohlfahrt @zainkergaye

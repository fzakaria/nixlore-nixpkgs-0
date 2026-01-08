From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: prepare Rust packages for structuredAttrs by putting variables in env
Date: Thu, 08 Jan 2026 09:24:58 +0000
Message-ID: <472376.c3722972441@nixpkgs.nixlore.dev>
In-Reply-To: <472376@nixpkgs.nixlore.dev>
References: <472376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472376#issuecomment-3722972441
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the UI here, the last push happened 6 minutes before the labels got applied.

Which is exactly the time that CI needs to run, so that's perfectly fine. The very first push didn't apply labels, because CI failed on that commit, so they only appeared after the second (and last) push. But as I said earlier, this was 3 weeks ago, so the mass rebuild was introduced on master inbetween.

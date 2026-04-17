From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Fri, 17 Apr 2026 16:16:25 +0000
Message-ID: <498040.c4269608935@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4269608935
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, we cannot really test as is, as the PR includes the change to OT.

I only saw this after the fact and did kinda get it to run. We should still re-test after, but at least I now know which small fixes are needed to the deps. Will clean up a bit and make a PR against @CertainLach's repo again.

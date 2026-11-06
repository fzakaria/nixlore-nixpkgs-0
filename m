From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerobyte: fix build reproducibility
Date: Fri, 06 Nov 2026 20:03:13 +0000
Message-ID: <583504.r5806223668@nixpkgs.nixlore.dev>
In-Reply-To: <583504@nixpkgs.nixlore.dev>
References: <583504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583504#pullrequestreview-5806223668
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix the reproducibility issue and there are no unexpected differences in the output compared to master, but I've heard about nitro for the first time while investigating this reproducibility issue and generally try to avoid the javascript ecosystem wherever possible. I'm unqualified to judge whether this is a correct fix.

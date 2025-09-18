From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Thu, 18 Sep 2025 07:38:59 +0000
Message-ID: <443620.c3305866652@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#issuecomment-3305866652
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All right, I've done another pass, including a new footnote system to explain the metrics, and splitting the ones that are equivalent out of the table so that they don't have to be cared about.

That's great stuff. Can we somehow hide some of these behind ``? Maybe just the unchanged variables entirely? Also I think "unchanged" should come after the "updated".

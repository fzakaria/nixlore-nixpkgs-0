From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {apple-sdk,makeDarwinBundle}: fix `lib.generators.toPlist` calls for deprecation
Date: Thu, 17 Jul 2025 14:14:39 +0000
Message-ID: <425943.c3084248778@nixpkgs.nixlore.dev>
In-Reply-To: <425943@nixpkgs.nixlore.dev>
References: <425943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425943#issuecomment-3084248778
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the formatting, sorry about that. Hopefully CI will go through on the bump if you rebase. There’s one remaining use but it’s in tests for the non‐escaped version so I’m hoping CI won’t complain about that one…

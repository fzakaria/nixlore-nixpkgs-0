From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: remove some trailing and leading spaces
Date: Thu, 26 Feb 2026 10:06:59 +0000
Message-ID: <485593.r3859868379@nixpkgs.nixlore.dev>
In-Reply-To: <485593@nixpkgs.nixlore.dev>
References: <485593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485593#pullrequestreview-3859868379
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine, but the bulk of the first commit is now redundant, so the whole thing should either be squashed, or the first commit should only change stuff that isn't changed again in the second.

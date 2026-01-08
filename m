From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: unify public attribute set and ast
Date: Thu, 08 Jan 2026 16:38:21 +0000
Message-ID: <478113.r3640253235@nixpkgs.nixlore.dev>
In-Reply-To: <478113@nixpkgs.nixlore.dev>
References: <478113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478113#pullrequestreview-3640253235
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does make it impossible to have an internal helper function, which could be annoying.

I thought nixdoc suipported `unsafeGetAttrPos` to find attribute positions, or am I confused with another tool?

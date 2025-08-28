From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Thu, 28 Aug 2025 16:59:06 +0000
Message-ID: <428293.c3234259988@nixpkgs.nixlore.dev>
In-Reply-To: <428293@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#issuecomment-3234259988
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but could you squash/amend the commits so that the `lib.fileset` commits have the right formatting from the get go, and `lib.types.fileset` is in one commit?
(If that's a hassle, I guess re-committing with `git add --patch` might be an option, as they seem not to overlap?)

From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Mon, 02 Mar 2026 22:26:27 +0000
Message-ID: <476455.c3987294735@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3987294735
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I make the next round of edits to this - I'm wondering if there is any simpler version of this that is merge-able with just package maintainer permissions? Are there some PRs that don't need committer approval?

I could see how this one is definitely requiring it because of the changes to the package list, but if that file wasn't edited and the version selection was moved into the package (withProtocolVersion?) would that let us get this over the finish line?

Would kind of like to get something in before the next release of NixOS! :/

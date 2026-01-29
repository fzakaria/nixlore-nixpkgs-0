From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 17:43:35 +0000
Message-ID: <485079.c3819234571@nixpkgs.nixlore.dev>
In-Reply-To: <485079@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#issuecomment-3819234571
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find it in the manual, how should I handle this error? Old release notes complain about nonexistent (renamed) option and I think this change needs to appear in new release notes. Any hints?

It's in the release notes for 22.05. Go ahead and edit that so it doesn't link to the option and add a note `(renamed to xxx xxx in 26.05)`. Then add your parts to the 26.05 release notes.

From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: we should instantly close PRs that don't contain the automation/ai and contribution checkboxs
Date: Thu, 13 Aug 2026 01:14:31 +0000
Message-ID: <551976.c5274728319@nixpkgs.nixlore.dev>
In-Reply-To: <551976@nixpkgs.nixlore.dev>
References: <551976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551976#issuecomment-5274728319
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible for someone to remove the checklist without thinking - so I'd say to include a message saying "if you removed these by accident, please create a new PR with them included!".

Also, some checkboxes are deleted for cleanliness sometimes (like the NixOS release note entry on a simple version bump). i don't think we should guarantee ALL checkboxes are defined.

In favor of the idea, to be clear - just adding some things I think should be noted for the implementation.

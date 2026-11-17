From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Tue, 17 Nov 2026 14:40:51 +0000
Message-ID: <589077.c6951249327@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#issuecomment-6951249327
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is worth better data, I think what matters is that  

> how could we have handled this better?

is about things compeltely outside the procedural rules. We already have procedural rules that say that what has happened should not have happened, for _both_ of the merges — so, what are the parts that we may hope to improve in reality?

I agree that _fast-merged_ reverts are inherently strong statements, and I see the idea to document the standard of justification for them. But the more I look at the rest, at the general revert discussion, the more it becomes a fully general list of all possible justifications for a change — is this part just a distraction from the more useful part (and why not)?

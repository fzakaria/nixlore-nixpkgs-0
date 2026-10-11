From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fzf: 0.72.0 -> 0.74.5
Date: Sun, 11 Oct 2026 12:59:31 +0000
Message-ID: <572684.c6109277366@nixpkgs.nixlore.dev>
In-Reply-To: <572684@nixpkgs.nixlore.dev>
References: <572684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572684#issuecomment-6109277366
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Title says 0.74.4 but this goes to 0.74.5, and it's missing the [26.05] prefix. Could you link the master PRs and the GHSAs in the description too? Heads up that 0.74.4 changes how the vim plugin behaves (async fzf#run returns an empty list), which might surprise people on stable.

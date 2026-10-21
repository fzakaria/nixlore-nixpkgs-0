From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seerr: 3.5.0 -> 3.5.1
Date: Wed, 21 Oct 2026 17:00:18 +0000
Message-ID: <576914.c6321713134@nixpkgs.nixlore.dev>
In-Reply-To: <576914@nixpkgs.nixlore.dev>
References: <576914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576914#issuecomment-6321713134
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but I also am not sure why this change justifies potentially restarting people's services (and Hydra builds). IMO not every bump is worth merging and we should be more judicious (and look at diffs of bumps we propose).

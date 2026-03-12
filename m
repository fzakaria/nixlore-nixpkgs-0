From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jai: 0.2.025 -> 0.2.026
Date: Thu, 12 Mar 2026 21:15:22 +0000
Message-ID: <499355.c4050167349@nixpkgs.nixlore.dev>
In-Reply-To: <499355@nixpkgs.nixlore.dev>
References: <499355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499355#issuecomment-4050167349
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lalishansh it looks like CI is failing because this PR currently includes an extraneous merge commit. You'll need to squash your two current commits into just one non-merge commit before a committer will merge this.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actions for staging branchoff: release-notes 26.05 init and periodic-merge
Date: Tue, 18 Nov 2025 18:30:48 +0000
Message-ID: <461526.c3549040837@nixpkgs.nixlore.dev>
In-Reply-To: <461526@nixpkgs.nixlore.dev>
References: <461526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461526#issuecomment-3549040837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that we don't have merge queues enabled for staging-25.11, yet - we might need to add this to this step in the release procedure as well. I think we only added a note for later, for branch-off from master.

Edit: to be clear; i just enabled them manually and will open a PR to the org repo now.

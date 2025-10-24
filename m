From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: close empty PRs
Date: Fri, 24 Oct 2025 17:26:03 +0000
Message-ID: <453060.c3444184510@nixpkgs.nixlore.dev>
In-Reply-To: <453060@nixpkgs.nixlore.dev>
References: <453060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453060#issuecomment-3444184510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't think so. The "unable to reopen" is a thing that happens when a PR is closed and then the branch is force pushed to while it's closed. I'm not sure what the PR closed, but it was not this job.

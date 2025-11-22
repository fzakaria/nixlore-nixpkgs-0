From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuba: 2.14.0 -> 2.14.1
Date: Sat, 22 Nov 2025 17:59:11 +0000
Message-ID: <464029.c3566929134@nixpkgs.nixlore.dev>
In-Reply-To: <464029@nixpkgs.nixlore.dev>
References: <464029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464029#issuecomment-3566929134
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For packages you maintain, you can use `@NixOS/nixpkgs-merge-bot merge`. 
It will fail as the PR was not created by r-ryantm but will put it will get on the failed invocation list which usually helps to get these merge faster

for basic version bumps, just wait for a committer to approve and merge (merge bot helps)

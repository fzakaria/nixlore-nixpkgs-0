From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 141.0.3-1 -> 142.0.1
Date: Wed, 20 Aug 2025 08:16:28 +0000
Message-ID: <435116.r3135344874@nixpkgs.nixlore.dev>
In-Reply-To: <435116@nixpkgs.nixlore.dev>
References: <435116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435116#pullrequestreview-3135344874
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the future: Can you add the release notes as well as the references to fixed CVEs into your commit message? That way, it becomes much easier to `git log --grep CVE-<...>` to see if a security issue was addressed yet.

It'd be nice if you edited this PRs commit too. I updated the PR description with the relevant details already, just needs a copy-paste + push.

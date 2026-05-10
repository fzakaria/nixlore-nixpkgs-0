From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sun, 10 May 2026 08:58:50 +0000
Message-ID: <518449.c4414892929@nixpkgs.nixlore.dev>
In-Reply-To: <518449@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#issuecomment-4414892929
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it's nice to see a quick implementation. However I think the current PR is not ideal for the following reasons:
- It tries to fix an issue for which the solution is still under active discussion
- The PR description doesn't contain any insight in your thinking about the issue
- Review comments wrongly marked as fixed, without any response from your end

In the future please first contribute to the issue conversation. Or take some time to put together a description, that at least explains why you went ahead with making the PR, without contributing to the issue.

I don't want to discourage you contributing. But to make the process efficient for all parties it'd be useful to keep the above in mind.

I'm not sure if an AI was used to generate this and I don't really mind if it was. I do however mind if the AI replaces thinking about the issue and if it generates a larger reviewing burden on contributors.

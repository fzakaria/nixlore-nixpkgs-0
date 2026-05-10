From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove hedning
Date: Sun, 10 May 2026 16:55:15 +0000
Message-ID: <518768.c4415828726@nixpkgs.nixlore.dev>
In-Reply-To: <518768@nixpkgs.nixlore.dev>
References: <518768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518768#issuecomment-4415828726
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maintainers/github-teams.json is supposed to accurately reflect the state of the teams in GitHub. Therefore, it should not be edited manually. All changes to teams listed in maintainers/github-teams.json should be performed in GitHub by a team maintainer. Team maintainers are listed in the github-teams.json file and in GitHub's UI. If there is no team maintainer available, an org owner can make the needed change, please contact one by following the instructions at https://github.com/NixOS/org/blob/main/doc/github-org-owners.md#how-to-contact-the-team. Thank you!

It's just for CI to not fail instantly for now. Removal from the team has to be done manually.

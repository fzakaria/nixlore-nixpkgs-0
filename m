From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: init
Date: Mon, 29 Jun 2026 17:06:06 +0000
Message-ID: <536668.c4835105186@nixpkgs.nixlore.dev>
In-Reply-To: <536668@nixpkgs.nixlore.dev>
References: <536668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536668#issuecomment-4835105186
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not see the point in an `AGENTS.md` file being anything more than a list of documentation locations. If documentation seems to belong in `AGENTS.md`, we should consider it being better suited for the main documentation. Anything more than that is overkill, in my opinion. If an agent can't comprehend our(admittedly not the best) docs that are already in the repo, I see no reason to accept those contributions, as we expect that humans are able to. Agents should also not be responsible for understanding guidelines beyond what is stated in the docs. Humans should always be in control and the ones with final understanding of changes. Therefore, I see no point in making it so agents can do all the thinking for someone.

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awscli: deprecate and mark for removal in 27.05
Date: Thu, 26 Nov 2026 11:04:56 +0000
Message-ID: <583585.c7190239235@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585#issuecomment-7190239235
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think?

IMHO, remove before 27.05 because this way we can remove `pacu` as well if upstream doesn't migrate.

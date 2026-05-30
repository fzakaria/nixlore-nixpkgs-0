From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base24-schemes: init at 0-unstable-2025-11-08
Date: Sat, 30 May 2026 17:49:52 +0000
Message-ID: <525983.r4395713862@nixpkgs.nixlore.dev>
In-Reply-To: <525983@nixpkgs.nixlore.dev>
References: <525983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525983#pullrequestreview-4395713862
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainer entry needs to be in a separate commit before the `base24-schemas: init ...` with commit message `maintainers: add nyxar77`.
What should the `->` in pr title / commit message express? Correct syntax is: `init at {version}`

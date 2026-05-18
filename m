From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Mon, 18 May 2026 13:43:07 +0000
Message-ID: <426308.c4478291530@nixpkgs.nixlore.dev>
In-Reply-To: <426308@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#issuecomment-4478291530
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

272 appears to be working on x86.

currently hitting a node24 warning:

> ##[warning]Node24 is not executable on this platform(e.g.,node binary missing or incompatible) . Using Node20 instead. Please upgrade the operating system of the agent to remain compatible with future updates of tasks: https://github.com/nodesource/distributions

From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Thu, 12 Feb 2026 14:13:24 +0000
Message-ID: <478650.c3891196603@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3891196603
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nemeott There shouldn't be a merge commit (3rd commit), you should rebase your initial 2 commits onto master instead. Otherwise CI linting fails: https://github.com/NixOS/nixpkgs/actions/runs/21934108959/job/63344530372?pr=478650

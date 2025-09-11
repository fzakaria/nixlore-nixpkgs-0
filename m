From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-yaml: switch to maintained fork
Date: Thu, 11 Sep 2025 16:06:26 +0000
Message-ID: <441864.c3281634428@nixpkgs.nixlore.dev>
In-Reply-To: <441864@nixpkgs.nixlore.dev>
References: <441864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441864#issuecomment-3281634428
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now, I'll remove it from the queue. If it is failing the lint checks that probably means the PR needs a rebase and reformat.

No, that was the temporary nixpkgs-vet error that comes up from time to time and just needs a restart of the job.

Although... nixpkgs-vet should be optional in the merge queue, IIRC. So maybe something is not working anyway.

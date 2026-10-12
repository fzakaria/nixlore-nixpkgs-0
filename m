From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Mon, 12 Oct 2026 15:59:57 +0000
Message-ID: <509289.c6127877408@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-6127877408
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force pushed with changes to use the repositories of @tasokait instead of @hoshinolina.
I also updated the description of this PR accordingly.
Note that now a certain version of Wine/Proton is needed, e.g. `GE-Proton11-1`; see https://github.com/tasokait/spout2pw/releases/tag/0.2.7.

I have not manually tested the changes on this branch yet and I will remove the draft status of this PR when I have tested the changes.

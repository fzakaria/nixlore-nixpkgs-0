From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: remove
Date: Tue, 30 Jun 2026 15:07:38 +0000
Message-ID: <536889.c4845024886@nixpkgs.nixlore.dev>
In-Reply-To: <536889@nixpkgs.nixlore.dev>
References: <536889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536889#issuecomment-4845024886
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe knownVulnerabilities would be better? Or just leaving it as is?

Sure, this is better, I see now removal may be a bit extreme for a such a simple pkg. I would at least like there to be a note to users about this and maybe to point to alternatives like `gdu` ( which is exactly the same functionality ).

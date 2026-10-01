From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero
Date: Thu, 01 Oct 2026 12:22:27 +0000
Message-ID: <568692.c5931343472@nixpkgs.nixlore.dev>
In-Reply-To: <568692@nixpkgs.nixlore.dev>
References: <568692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568692#issuecomment-5931343472
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is caused by the changes to Firefox. I discussed with hexa in the linked PR and can now present you a potential fix in PR https://github.com/NixOS/nixpkgs/pull/569006. I'm currently rebuilding and testing if everything works as it should.

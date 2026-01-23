From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: set pname and version
Date: Fri, 23 Jan 2026 04:04:30 +0000
Message-ID: <482448.c3788081912@nixpkgs.nixlore.dev>
In-Reply-To: <482448@nixpkgs.nixlore.dev>
References: <482448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482448#issuecomment-3788081912
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ocamlPackages` also does something similar. The important thing is that `pname` is the package name per the guidelines, and `version` is the numerical version. `name` is relatively arbitrary.

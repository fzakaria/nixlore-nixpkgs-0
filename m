From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_16: enable __structuredAttrs for nixpkgs-vet compliance
Date: Mon, 20 Apr 2026 11:23:06 +0000
Message-ID: <511699.c4280197006@nixpkgs.nixlore.dev>
In-Reply-To: <511699@nixpkgs.nixlore.dev>
References: <511699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511699#issuecomment-4280197006
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nixpkgs-vet check did succeed already: [NixOS/nixpkgs/actions/runs/24555930398/job/71792339831?pr=509719](https://github.com/NixOS/nixpkgs/actions/runs/24555930398/job/71792339831?pr=509719)
> 
> Is this really necessary?

IA, the default will be soon enable [structuredAttrsByDefault](https://nixos.org/manual/nixpkgs/stable/#opt-structuredAttrsByDefault)

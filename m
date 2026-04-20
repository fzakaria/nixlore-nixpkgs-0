From: "gmodena" <gmodena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_16: enable __structuredAttrs for nixpkgs-vet compliance
Date: Mon, 20 Apr 2026 12:18:33 +0000
Message-ID: <511699.c4280624187@nixpkgs.nixlore.dev>
In-Reply-To: <511699@nixpkgs.nixlore.dev>
References: <511699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511699#issuecomment-4280624187
X-GitHub-Login: gmodena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nixpkgs-vet check did succeed already: https://github.com/NixOS/nixpkgs/actions/runs/24555930398/job/71792339831?pr=509719
> 
> Is this really necessary?

Urgh. My bad. Possibly i was looking at an old commit https://github.com/NixOS/nixpkgs/actions/runs/24412276862/job/71312173901.
Apologies for the noise.

@Eveeifyeve 
> IA, the default will be soon enable [structuredAttrsByDefault](https://nixos.org/manual/nixpkgs/stable/#opt-structuredAttrsByDefault)

Shall I just close this PR ?

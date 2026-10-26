From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] htslib: 1.22 -> 1.24; samtools: 1.22.1 -> 1.24; bcftools: 1.22 -> 1.24
Date: Mon, 26 Oct 2026 22:44:44 +0000
Message-ID: <578983.c6429101405@nixpkgs.nixlore.dev>
In-Reply-To: <578983@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983#issuecomment-6429101405
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578983`
Commit: `d70a42f7d5ecbbdf834b0e8543d05175f8dd5ecc`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- hap-py
- vep

  ✅ 24 packages built:

- angsd
- bcftools
- htslib
- delly
- mosdepth
- octopus-caller
- grenedalf
- python313Packages.pysam
- python313Packages.cyvcf2
- python314Packages.cyvcf2
- python314Packages.pysam
- samtools
- salmon
- python313Packages.htseq
- python314Packages.cnvkit
- tiddit
- deeptools
- python313Packages.cnvkit
- python314Packages.pybedtools
- python314Packages.pywfa
- python313Packages.pywfa
- python313Packages.pybedtools
- python314Packages.htseq
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- vep

  ✅ 22 packages built:

- angsd
- delly
- grenedalf
- htslib
- bcftools
- mosdepth
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- python313Packages.cyvcf2
- python313Packages.pywfa
- python313Packages.pysam
- python314Packages.cyvcf2
- samtools
- salmon
- python314Packages.pysam
- python314Packages.pywfa
- python314Packages.htseq
- python314Packages.pybedtools
- python313Packages.pybedtools
- python313Packages.cnvkit
- deeptools
- python314Packages.cnvkit
- python313Packages.htseq

---
### `aarch64-darwin`

  ✅ 21 packages built:

- angsd
- salmon
- htslib
- python313Packages.pybedtools
- python313Packages.pysam
- bcftools
- grenedalf
- samtools
- python314Packages.pysam
- python314Packages.pywfa
- delly
- python314Packages.cyvcf2
- python313Packages.cyvcf2
- python313Packages.pywfa
- python313Packages.htseq
- python314Packages.pybedtools
- python314Packages.htseq
- python314Packages.cnvkit
- python313Packages.cnvkit
- deeptools
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)

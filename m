From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blosc2: disable tests that generate excess threads
Date: Thu, 15 Jan 2026 09:41:58 +0000
Message-ID: <480209.c3753797901@nixpkgs.nixlore.dev>
In-Reply-To: <480209@nixpkgs.nixlore.dev>
References: <480209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480209#issuecomment-3753797901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480209`
Commit: `01c5794095e618fd92f914b36192c76e00411c3a`

---
### `x86_64-linux`

  :white_check_mark: 91 packages built:

- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- meshtastic
- meshtastic.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.apptools
- python314Packages.apptools.dist
- python314Packages.blosc2
- python314Packages.blosc2.dist
- python314Packages.deepdish
- python314Packages.deepdish.dist
- python314Packages.envisage
- python314Packages.envisage.dist
- python314Packages.flammkuchen
- python314Packages.flammkuchen.dist
- python314Packages.h5io
- python314Packages.h5io.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.mdtraj
- python314Packages.mdtraj.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.mne
- python314Packages.mne.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pyseries
- python314Packages.pyseries.dist
- python314Packages.tables
- python314Packages.tables.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :white_check_mark: 80 packages built:

- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- meshtastic
- meshtastic.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python314Packages.apptools
- python314Packages.apptools.dist
- python314Packages.blosc2
- python314Packages.blosc2.dist
- python314Packages.deepdish
- python314Packages.deepdish.dist
- python314Packages.envisage
- python314Packages.envisage.dist
- python314Packages.flammkuchen
- python314Packages.flammkuchen.dist
- python314Packages.h5io
- python314Packages.h5io.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.mdtraj
- python314Packages.mdtraj.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.mne
- python314Packages.mne.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pyseries
- python314Packages.pyseries.dist
- python314Packages.tables
- python314Packages.tables.dist
- tocpdf
- tocpdf.dist

---
### `aarch64-darwin`

  :white_check_mark: 75 packages built:

- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.apptools
- python314Packages.apptools.dist
- python314Packages.blosc2
- python314Packages.blosc2.dist
- python314Packages.deepdish
- python314Packages.deepdish.dist
- python314Packages.envisage
- python314Packages.envisage.dist
- python314Packages.flammkuchen
- python314Packages.flammkuchen.dist
- python314Packages.h5io
- python314Packages.h5io.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.mdtraj
- python314Packages.mdtraj.dist
- python314Packages.mne
- python314Packages.mne.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pyseries
- python314Packages.pyseries.dist
- python314Packages.tables
- python314Packages.tables.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

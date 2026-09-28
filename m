From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Mon, 28 Sep 2026 13:36:36 +0000
Message-ID: <521260.c5870975799@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-5870975799
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures of maintained packages maybe worth another look:

* [cachix](https://hydra.nixos.org/build/345739842) @domenkozar
* [hnix-store-core 0.8](https://hydra.nixos.org/build/345742028), [hnix-store-core 0.7](https://hydra.nixos.org/build/345742051) @sorki 
* [hercules-ci, hci, hercules-ci-agent](https://hydra.nixos.org/build/345741900), [hercules-ci-api](https://hydra.nixos.org/build/345741900) @roberth 
* [changelog-d](https://hydra.nixos.org/build/345738176) @roberth 
* [http-barf](https://hydra.nixos.org/build/345742283) @MangoIV 
* [strongweak](https://hydra.nixos.org/build/345745530) @raehik 
* [pinboard-notes-backup](https://hydra.nixos.org/build/345746755) @bdesham 
* [taffybar](https://hydra.nixos.org/build/345746850) @rvl 
* [echidna](https://hydra.nixos.org/build/346883308) @hellwolf @arcz 
* [hevm](https://hydra.nixos.org/build/346883325) @hellwolf 
* [pdftotext](https://hydra.nixos.org/build/345743902) @mpscholten 
* [ihp](https://hydra.nixos.org/build/345742463), [ihp-ide](https://hydra.nixos.org/build/345742537) @mpscholten 
* [rhine](https://hydra.nixos.org/build/345744591), [rhine-gloss](https://hydra.nixos.org/build/345744627), [time-domain](https://hydra.nixos.org/build/345745877) @turion 
* [changeset](https://hydra.nixos.org/build/345739914/step/2/log) @turion

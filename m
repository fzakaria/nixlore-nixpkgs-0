From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: set __structuredAttrs = true for result package
Date: Tue, 07 Jul 2026 18:20:14 +0000
Message-ID: <539303.c4907105230@nixpkgs.nixlore.dev>
In-Reply-To: <539303@nixpkgs.nixlore.dev>
References: <539303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539303#issuecomment-4907105230
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539303 -p t -p redis-dump -p itamae -p neocities -p cadre -p twurl -p cucumber -p zsteg -p one_gadget -p youplot -p wayback_machine_downloader -p waterfurnace_aurora -p pry -p procodile -p pru -p taskjuggler -p schleuder -p scss-lint -p td -p schleuder-cli -p hue-cli -p kamal -p puppet-bolt -p puppet-lint -p puppet -p timetrap -p oxidized -p pdk -p krane -p kramdown-asciidoc -p wpscan -p licensed -p cddlc -p cddl -p sass -p asciidoctor -p asmrepl -p asciidoctor-with-extensions -p sublime_syntax_convertor -p mdl -p xcpretty -p xcode-install -p gemstash -p jekyll -p gollum -p danger-gitlab -p gitlab-triage -p fusuma -p github-changelog-generator -p overcommit -p hexapdf -p image_optim -p vimgolf -p fastlane -p facter -p cbor-diag -p jazzy -p iruby -p riemann-dash -p chef-cli -p riemann-tools -p doing -p rake -p serverspec -p inspec -p rufo -p pt -p terraform-landscape -p terraforming -p brakeman -p _3llo -p r10k -p sqlint -p pgsync -p showoff -p vpsfree-client -p cocoapods -p ledger-web -p coltrane -p completely -p bashly -p colorls -p lolcat -p corundum -p maid -p matter-compiler -p mailcatcher`
Commit: [`76bece3dff1137372e0162be2480a48aec892434`](https://github.com/NixOS/nixpkgs/commit/76bece3dff1137372e0162be2480a48aec892434) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76bece3dff1137372e0162be2480a48aec892434..pull/539303/head))
Merge: [`f978d9d45d3ac5fb786a85553816b518948f4860`](https://github.com/NixOS/nixpkgs/commit/f978d9d45d3ac5fb786a85553816b518948f4860)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/28888065230/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- schleuder
:white_check_mark: 84 packages built:

- _3llo
- asciidoctor
- asciidoctor-with-extensions
- asmrepl
- bashly
- brakeman
- cadre
- cbor-diag
- cddl
- cddlc
- chef-cli
- colorls
- coltrane
- completely
- corundum
- cucumber
- danger-gitlab
- doing
- facter
- fastlane
- fusuma
- gemstash
- github-changelog-generator
- gitlab-triage
- gollum
- hexapdf
- hue-cli
- image_optim
- inspec
- iruby
- itamae
- jekyll
- kamal
- kramdown-asciidoc
- krane
- ledger-web
- licensed
- lolcat
- maid
- mailcatcher
- matter-compiler
- mdl
- neocities
- one_gadget
- overcommit
- oxidized
- pdk
- pgsync
- procodile
- pru
- pry
- pt
- puppet
- puppet-bolt
- puppet-lint
- r10k
- rake
- redis-dump
- riemann-dash
- riemann-tools
- rufo
- sass
- schleuder-cli
- scss-lint
- serverspec
- showoff
- sqlint
- sublime_syntax_convertor
- t
- taskjuggler
- td
- terraform-landscape
- terraforming
- timetrap
- twurl
- vimgolf
- vpsfree-client
- waterfurnace_aurora
- wayback_machine_downloader
- wpscan
- xcode-install
- xcpretty
- youplot
- zsteg

---
### `aarch64-linux`
:x: 1 package failed to build:

- schleuder
:white_check_mark: 83 packages built:

- _3llo
- asciidoctor
- asciidoctor-with-extensions
- bashly
- brakeman
- cadre
- cbor-diag
- cddl
- cddlc
- chef-cli
- colorls
- coltrane
- completely
- corundum
- cucumber
- danger-gitlab
- doing
- facter
- fastlane
- fusuma
- gemstash
- github-changelog-generator
- gitlab-triage
- gollum
- hexapdf
- hue-cli
- image_optim
- inspec
- iruby
- itamae
- jekyll
- kamal
- kramdown-asciidoc
- krane
- ledger-web
- licensed
- lolcat
- maid
- mailcatcher
- matter-compiler
- mdl
- neocities
- one_gadget
- overcommit
- oxidized
- pdk
- pgsync
- procodile
- pru
- pry
- pt
- puppet
- puppet-bolt
- puppet-lint
- r10k
- rake
- redis-dump
- riemann-dash
- riemann-tools
- rufo
- sass
- schleuder-cli
- scss-lint
- serverspec
- showoff
- sqlint
- sublime_syntax_convertor
- t
- taskjuggler
- td
- terraform-landscape
- terraforming
- timetrap
- twurl
- vimgolf
- vpsfree-client
- waterfurnace_aurora
- wayback_machine_downloader
- wpscan
- xcode-install
- xcpretty
- youplot
- zsteg

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 81 packages built:

- _3llo
- asciidoctor
- asciidoctor-with-extensions
- bashly
- brakeman
- cadre
- cbor-diag
- cddl
- cddlc
- chef-cli
- cocoapods
- colorls
- coltrane
- completely
- corundum
- cucumber
- danger-gitlab
- doing
- facter
- fastlane
- gemstash
- github-changelog-generator
- gitlab-triage
- gollum
- hexapdf
- hue-cli
- image_optim
- inspec
- iruby
- itamae
- jazzy
- jekyll
- kamal
- kramdown-asciidoc
- krane
- lolcat
- maid
- mailcatcher
- matter-compiler
- mdl
- neocities
- one_gadget
- overcommit
- pdk
- pgsync
- procodile
- pru
- pry
- pt
- puppet
- puppet-bolt
- puppet-lint
- r10k
- rake
- redis-dump
- riemann-dash
- riemann-tools
- rufo
- sass
- schleuder-cli
- scss-lint
- serverspec
- showoff
- sqlint
- sublime_syntax_convertor
- t
- taskjuggler
- td
- terraform-landscape
- terraforming
- timetrap
- twurl
- vimgolf
- vpsfree-client
- waterfurnace_aurora
- wayback_machine_downloader
- wpscan
- xcode-install
- xcpretty
- youplot
- zsteg

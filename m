From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundled-common, bundlerEnv: always use `__structuredAttrs = true`
Date: Thu, 09 Jul 2026 03:26:52 +0000
Message-ID: <539805.c4921296222@nixpkgs.nixlore.dev>
In-Reply-To: <539805@nixpkgs.nixlore.dev>
References: <539805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539805#issuecomment-4921296222
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539805 -p drake -p ceedling -p fpm -p licensee -p haste-client -p t -p redis-dump -p itamae -p neocities -p cadre -p twurl -p cucumber -p zsteg -p one_gadget -p youplot -p wayback_machine_downloader -p waterfurnace_aurora -p pry -p procodile -p pru -p taskjuggler -p schleuder -p scss-lint -p td -p schleuder-cli -p hue-cli -p kamal -p puppet-bolt -p puppet-lint -p puppet -p timetrap -p oxidized -p pdk -p krane -p kramdown-asciidoc -p wpscan -p licensed -p cddlc -p cddl -p sass -p asciidoctor -p asmrepl -p asciidoctor-with-extensions -p sublime_syntax_convertor -p mdl -p xcpretty -p xcode-install -p gemstash -p jekyll -p gollum -p danger-gitlab -p gitlab-triage -p fusuma -p github-changelog-generator -p overcommit -p hexapdf -p image_optim -p vimgolf -p fastlane -p facter -p cbor-diag -p jazzy -p iruby -p riemann-dash -p chef-cli -p riemann-tools -p doing -p rake -p serverspec -p inspec -p rufo -p pt -p terraform-landscape -p terraforming -p brakeman -p _3llo -p r10k -p sqlint -p pgsync -p showoff -p vpsfree-client -p cocoapods -p ledger-web -p coltrane -p completely -p bashly -p colorls -p lolcat -p corundum -p maid -p matter-compiler -p mailcatcher`
Commit: [`0fe8db35da30f20c0ecd80f65cf0d75b949f92f7`](https://github.com/NixOS/nixpkgs/commit/0fe8db35da30f20c0ecd80f65cf0d75b949f92f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fe8db35da30f20c0ecd80f65cf0d75b949f92f7..pull/539805/head))
Merge: [`137a59376447d251b89d639d0f70b584924d9a7e`](https://github.com/NixOS/nixpkgs/commit/137a59376447d251b89d639d0f70b584924d9a7e)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/28991400032/attempts/2

---
### `x86_64-linux`
:x: 1 package failed to build:

- schleuder
:white_check_mark: 89 packages built:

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
- ceedling
- chef-cli
- colorls
- coltrane
- completely
- corundum
- cucumber
- danger-gitlab
- doing
- drake
- facter
- fastlane
- fpm
- fusuma
- gemstash
- github-changelog-generator
- gitlab-triage
- gollum
- haste-client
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
- licensee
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
:white_check_mark: 88 packages built:

- _3llo
- asciidoctor
- asciidoctor-with-extensions
- bashly
- brakeman
- cadre
- cbor-diag
- cddl
- cddlc
- ceedling
- chef-cli
- colorls
- coltrane
- completely
- corundum
- cucumber
- danger-gitlab
- doing
- drake
- facter
- fastlane
- fpm
- fusuma
- gemstash
- github-changelog-generator
- gitlab-triage
- gollum
- haste-client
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
- licensee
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
:white_check_mark: 86 packages built:

- _3llo
- asciidoctor
- asciidoctor-with-extensions
- bashly
- brakeman
- cadre
- cbor-diag
- cddl
- cddlc
- ceedling
- chef-cli
- cocoapods
- colorls
- coltrane
- completely
- corundum
- cucumber
- danger-gitlab
- doing
- drake
- facter
- fastlane
- fpm
- gemstash
- github-changelog-generator
- gitlab-triage
- gollum
- haste-client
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
- licensee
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

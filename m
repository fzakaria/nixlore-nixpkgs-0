From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversionClient: fix Perl bindings with SWIG 4.4
Date: Wed, 06 May 2026 19:06:33 +0000
Message-ID: <517383.c4391084365@nixpkgs.nixlore.dev>
In-Reply-To: <517383@nixpkgs.nixlore.dev>
References: <517383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517383#issuecomment-4391084365
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517383`
Commit: [`9623f994159ba79ad58a3d62d38af00d7c678865`](https://github.com/NixOS/nixpkgs/commit/9623f994159ba79ad58a3d62d38af00d7c678865) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9623f994159ba79ad58a3d62d38af00d7c678865..pull/517383/head))
Merge: [`a4c13f2ce36758506f9b346b5db0c98d813297c1`](https://github.com/NixOS/nixpkgs/commit/a4c13f2ce36758506f9b346b5db0c98d813297c1)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/25451383349

---
### `x86_64-linux`

  :white_check_mark: 63 packages built:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- git-doc (git-doc.debug, git-doc.doc, gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- hydra
- hydra.doc
- ikiwiki-full
- kdePackages.kdev-php
- kdePackages.kdev-php.debug
- kdePackages.kdev-php.dev
- kdePackages.kdev-php.devtools
- kdePackages.kdev-python
- kdePackages.kdev-python.debug
- kdePackages.kdev-python.dev
- kdePackages.kdev-python.devtools
- kdePackages.kdevelop
- kdePackages.kdevelop.debug
- kdePackages.kdevelop.dev
- kdePackages.kdevelop.devtools
- kdesvn
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- patroni
- patroni.dist
- perlPackages.SVNSimple (perl5Packages.SVNSimple)
- perlPackages.SVNSimple.devdoc (perl5Packages.SVNSimple.devdoc)
- python313Packages.pysvn
- python313Packages.rbtools
- python313Packages.rbtools.dist
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.pysvn
- python314Packages.rbtools
- python314Packages.rbtools.dist
- python314Packages.ydiff
- python314Packages.ydiff.dist
- rapidsvn
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- thcrap-steam-proton-wrapper
- vcs2l
- vcs2l.dist
- weblate
- weblate.dist
- weblate.static
- wp4nix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 37 packages built:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- git-doc (git-doc.doc, gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- perlPackages.SVNSimple (perl5Packages.SVNSimple)
- perlPackages.SVNSimple.devdoc (perl5Packages.SVNSimple.devdoc)
- python313Packages.rbtools
- python313Packages.rbtools.dist
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.rbtools
- python314Packages.rbtools.dist
- python314Packages.ydiff
- python314Packages.ydiff.dist
- rapidsvn
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- vcs2l
- vcs2l.dist
- wp4nix

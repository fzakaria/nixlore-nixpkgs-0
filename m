From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_poppler:_25.07.0_=E2=86=92_25.10.0?=
Date: Sun, 26 Oct 2025 16:40:23 +0000
Message-ID: <452081.c3448684697@nixpkgs.nixlore.dev>
In-Reply-To: <452081@nixpkgs.nixlore.dev>
References: <452081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452081#issuecomment-3448684697
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch does not apply on my machine, nor in [Hydra](https://hydra.nixos.org/build/311282452/nixlog/2)
```
libreoffice> applying patch /nix/store/a7x6qsfrxry041jbx7gk4sd5srhdpqk1-7848e02819c007026952a3fdc9da0961333dc079.patch
libreoffice> patching file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.cxx
libreoffice> Reversed (or previously applied) patch detected!  Assume -R? [n] 
libreoffice> Apply anyway? [n] 
libreoffice> Skipping patch.
libreoffice> 1 out of 1 hunk ignored -- saving rejects to file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.cxx.rej
libreoffice> patching file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.hxx
libreoffice> Reversed (or previously applied) patch detected!  Assume -R? [n] 
libreoffice> Apply anyway? [n] 
libreoffice> Skipping patch.
libreoffice> 1 out of 1 hunk ignored -- saving rejects to file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.hxx.rej
```

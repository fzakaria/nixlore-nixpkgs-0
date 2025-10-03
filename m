From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-sitter-grammars.tree-sitter-todotxt: init at 2024-01-15
Date: Fri, 03 Oct 2025 21:40:59 +0000
Message-ID: <448345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448345
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# tree-sitter-grammars.tree-sitter-todotxt: init at 2024-01-15
```
tree-sitter-grammars.tree-sitter-todotxt: init at 2024-01-15
```
## Build info of packages affected directly
### tree-sitter-grammars.tree-sitter-todotxt

content of tree-sitter-grammars.tree-sitter-todotxt.out
```
/nix/store/mmhqbs1vagd0dypbxhh8821gbkcsfkr6-tree-sitter-todotxt-grammar-0.25.6
├── parser
└── queries
    └── highlights.scm

2 directories, 2 files
```
build log of tree-sitter-grammars.tree-sitter-todotxt
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3wq2nbq47wxgigdbygyl2g27ifhgv4kr-tree-sitter-todotxt-3937c5c
source root is tree-sitter-todotxt-3937c5c
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/mmhqbs1vagd0dypbxhh8821gbkcsfkr6-tree-sitter-todotxt-grammar-0.25.6
shrinking /nix/store/mmhqbs1vagd0dypbxhh8821gbkcsfkr6-tree-sitter-todotxt-grammar-0.25.6/parser
checking for references to /build/ in /nix/store/mmhqbs1vagd0dypbxhh8821gbkcsfkr6-tree-sitter-todotxt-grammar-0.25.6...
patching script interpreter paths in /nix/store/mmhqbs1vagd0dypbxhh8821gbkcsfkr6-tree-sitter-todotxt-grammar-0.25.6
stripping (with command strip and flags -S -p) in  /nix/store/mmhqbs1vagd0dypbxhh8821gbkcsfkr6-tree-sitter-todotxt-grammar-0.25.6/parser
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448345
base-commit: b447d2a2caa5e185e4b73f0c685961d73b1c069b

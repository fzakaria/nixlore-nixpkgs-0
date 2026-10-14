From: "auraecosystem" <auraecosystem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imap-tools: 1.15.1 -> 1.16.0
Date: Wed, 14 Oct 2026 19:59:21 +0000
Message-ID: <574122.c6177147614@nixpkgs.nixlore.dev>
In-Reply-To: <574122@nixpkgs.nixlore.dev>
References: <574122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574122#issuecomment-6177147614
X-GitHub-Login: auraecosystem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Sent from Outlook for iOS<https://aka.ms/o0ukef>
________________________________
From: dotlambda ***@***.***>
Sent: Wednesday, 14 October 2026 20:54:03
To: NixOS/nixpkgs ***@***.***>
Cc: Subscribed ***@***.***>
Subject: [NixOS/nixpkgs] python3Packages.imap-tools: 1.15.1 -> 1.16.0 (PR #574122)

Diff: ***@***.***<https://github.com/ikvk/imap_tools/compare/v1.15.1...v1.16.0>

Changelog: https://github.com/ikvk/imap_tools/blob/v1.16.0/docs/release_notes.rst

Things done

  *    Fits CONTRIBUTING.md<https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md>, pkgs/README.md<https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md>, maintainers/README.md<https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md> and other READMEs.
  *    Follows the automation/AI policy<https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy>.
  *   Built on platform:
     *    x86_64-linux
     *    aarch64-linux
     *    aarch64-darwin
  *   Tested, as applicable:
     *    Basic functionality of all binary files, usually in ./result/bin/.
     *    Ran nixpkgs-review on this PR. See nixpkgs-review usage<https://github.com/Mic92/nixpkgs-review#usage>.
     *    Package tests<https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests> at passthru.tests.
     *    NixOS tests<https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests> in nixos/tests<https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>.
     *    Tests in lib/tests<https://github.com/NixOS/nixpkgs/blob/master/lib/tests> or pkgs/test<https://github.com/NixOS/nixpkgs/blob/master/pkgs/test> for functions and "core" functionality.
  *   Nixpkgs Release Notes
     *    Package update: when the change is major or breaking.
  *   NixOS Release Notes
     *    Module addition: when adding a new NixOS module.
     *    Module update: when the change is significant.

________________________________
You can view, comment on, or merge this pull request online at:

  https://github.com/NixOS/nixpkgs/pull/574122

Commit Summary

  *   a67de5a<https://github.com/NixOS/nixpkgs/pull/574122/commits/a67de5a66c2fc8f98da31f122b1a2a2dda5b2391> python3Packages.imap-tools: 1.15.1 -> 1.16.0

File Changes

(1 file<https://github.com/NixOS/nixpkgs/pull/574122/files>)

  *   M pkgs/development/python-modules/imap-tools/default.nix<https://github.com/NixOS/nixpkgs/pull/574122/files#diff-ff6d64bfcd012d320154eef3e3f44f685202950ee616433a5b716b4cd6e897ec> (4)

Patch Links:

  *   https://github.com/NixOS/nixpkgs/pull/574122.patch
  *   https://github.com/NixOS/nixpkgs/pull/574122.diff

—
Reply to this email directly, view it on GitHub<https://github.com/NixOS/nixpkgs/pull/574122?email_source=notifications&email_token=B36BGJ4YK3A6ATAKYS2LMST5T7KVXA5CNFSNUABEM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UF42DQNRTGY2DENRWGWTHEZLBONXW5KTTOVRHGY3SNFRGKZFFMV3GK3TUVRTG633UMVZF6Y3MNFRWW>, or unsubscribe<https://github.com/notifications/unsubscribe-auth/B36BGJ6XQ7UEI2APYPDRQFL5T7KVXAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GU4DKNBWGA4DMOBXUF3AE>.
You are receiving this because you are subscribed to this thread.Message ID: ***@***.***>

From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sat, 26 Sep 2026 22:05:08 +0000
Message-ID: <511229.c5850296969@nixpkgs.nixlore.dev>
In-Reply-To: <511229@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#issuecomment-5850296969
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased again. Commented 12 packages on the test command in https://github.com/NixOS/nixpkgs/pull/511229#issuecomment-4361779302 as they no longer build on haskell-updates. Tried rebasing on staging, and while I got no conflicts, the build fails much much earlier (cmake-minimal)

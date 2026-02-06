From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SPIRE NixOS Module
Date: Fri, 06 Feb 2026 10:49:20 +0000
Message-ID: <481447.c3859657900@nixpkgs.nixlore.dev>
In-Reply-To: <481447@nixpkgs.nixlore.dev>
References: <481447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481447#issuecomment-3859657900
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're okay with using join tokens you don't need the TPM plugin to use spire. Spire is pluggable and supports dozens of different attestation methods.

From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] python3Packages: enable structuredAttrs for packages needed for Rust
Date: Thu, 08 Oct 2026 17:25:23 +0000
Message-ID: <546248.c6065371531@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248#issuecomment-6065371531
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

structuredAttrs is enabled for python packages by default (staging for now) since the latest `python-updates`: https://github.com/NixOS/nixpkgs/pull/554025/changes#diff-c263b18f23de7c1f00ed846783c3b977718aae8cdfdd89fc82adcf365d1d8beb

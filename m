From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Rust Tarmageddon (CVE-2025-62518)
Date: Tue, 28 Oct 2025 08:06:18 +0000
Message-ID: <455265.c3455084912@nixpkgs.nixlore.dev>
In-Reply-To: <455265@nixpkgs.nixlore.dev>
References: <455265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455265#issuecomment-3455084912
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlasmaPower isn't the idea behind ripgrep-all to recurse into files, including archives, to find things? Wouldn't that mean that there's potentially a chain of software invoked on inner archive content?

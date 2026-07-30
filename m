From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: fix gpuCheck metadata check
Date: Thu, 30 Jul 2026 07:25:22 +0000
Message-ID: <547327.c5127900805@nixpkgs.nixlore.dev>
In-Reply-To: <547327@nixpkgs.nixlore.dev>
References: <547327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547327#issuecomment-5127900805
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be preferable to skip this metadata check completely (for the `.gpuCheck` instance)?

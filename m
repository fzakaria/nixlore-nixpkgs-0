From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrt: init at 2.21.75; fastflowlm: init at 0.9.34
Date: Sat, 28 Feb 2026 10:12:53 +0000
Message-ID: <494907.c3976790653@nixpkgs.nixlore.dev>
In-Reply-To: <494907@nixpkgs.nixlore.dev>
References: <494907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494907#issuecomment-3976790653
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @robcohen has been working [out of tree](https://github.com/robcohen/nix-amd-npu?rgh-link-date=2026-02-27T20%3A45%3A58Z) on packaging and building a NixOS module for the AMD NPU projects, which includes `xrt`, with what appears to be [some plan to upstream](https://github.com/robcohen/nix-amd-npu?tab=readme-ov-file&rgh-link-date=2026-02-27T20%3A45%3A58Z#contributing-to-nixpkgs). There might be value in coordinating.

Thank you, took a look at it. It was basically usable on my machine, but the directory structure is a little confusing. I took a while to organize the directory structure, trying to ensure that every file in it is in a standard location and valid. Unfortunately, this may require more maintenance effort.

From: "mzonski" <mzonski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: fix nvidia support
Date: Thu, 23 Oct 2025 16:05:43 +0000
Message-ID: <453147.c3437848263@nixpkgs.nixlore.dev>
In-Reply-To: <453147@nixpkgs.nixlore.dev>
References: <453147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453147#issuecomment-3437848263
X-GitHub-Login: mzonski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @codifryed, @OPNA2608, would you be able to review this change?
I have some other ongoing work regarding the coolercontrol package, but the change in this PR seems most important for NVIDIA users - without it, users are unable to see their GPU in the same way as on other distros, and the program is a wonderful utility for temperature control

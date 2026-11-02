From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: 1.14.1 -> 1.15.0
Date: Mon, 02 Nov 2026 17:18:36 +0000
Message-ID: <582311.c6583535771@nixpkgs.nixlore.dev>
In-Reply-To: <582311@nixpkgs.nixlore.dev>
References: <582311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582311#issuecomment-6583535771
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdfding.passthru.tests.e2e is expected failure on aarch64-linux gha runner due to lack of kvm and resources.

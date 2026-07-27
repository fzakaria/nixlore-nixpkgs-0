From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: replace copy_from_vm -> copy_from_machine
Date: Mon, 27 Jul 2026 12:41:38 +0000
Message-ID: <546280.c5091416081@nixpkgs.nixlore.dev>
In-Reply-To: <546280@nixpkgs.nixlore.dev>
References: <546280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546280#issuecomment-5091416081
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux on github actions doesn't have kvm and is not reliable for nixos tests.

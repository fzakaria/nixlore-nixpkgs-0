From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] livebook: 0.19.11 -> 0.19.12
Date: Wed, 09 Dec 2026 15:59:50 +0000
Message-ID: <599880.c7557214057@nixpkgs.nixlore.dev>
In-Reply-To: <599880@nixpkgs.nixlore.dev>
References: <599880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599880#issuecomment-7557214057
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

livebook.tests.livebook-service failure on github actions runner is due to lack of kvm and it is not powerful enough to run such nixos tests.

From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: add service
Date: Thu, 20 Aug 2026 12:35:11 +0000
Message-ID: <446117.c5355955998@nixpkgs.nixlore.dev>
In-Reply-To: <446117@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117#issuecomment-5355955998
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 i did :
* the changes you requested
	* i didn't add the hint because i don't know what should i change exactly
* rebased to avoid conflict
* tested using

  ```sh
  nix-build -A nixosTests.zellij
  ```

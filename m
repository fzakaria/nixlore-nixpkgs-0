From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.QuickChick: clean up old versions that are no longer exposed
Date: Tue, 21 Jul 2026 12:37:05 +0000
Message-ID: <538060.c5034079825@nixpkgs.nixlore.dev>
In-Reply-To: <538060@nixpkgs.nixlore.dev>
References: <538060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538060#issuecomment-5034079825
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous version of the PR, I was actually removing too much (removing versions that are still exposed). Now fixed to remove only versions for Coq < 8.17.

From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: unable to use opensc-pkcs11.so
Date: Sun, 07 Jun 2026 18:53:44 +0000
Message-ID: <529117.c4643684295@nixpkgs.nixlore.dev>
In-Reply-To: <529117@nixpkgs.nixlore.dev>
References: <529117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529117#issuecomment-4643684295
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works with OpenSSH_10.3p1 (current unstable), thanks!

Nevertheless, the stable versions (25.11/26.05) should be fixed, too, in order to have full reproducibility.

From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.11.2 -> 0.11.3
Date: Wed, 17 Sep 2025 16:44:06 +0000
Message-ID: <441649.c3303803970@nixpkgs.nixlore.dev>
In-Reply-To: <441649@nixpkgs.nixlore.dev>
References: <441649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441649#issuecomment-3303803970
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per release notes:

[CVE-2025-8114](http://www.libssh.org/security/advisories/CVE-2025-8114.txt): Fix NULL pointer dereference after allocation failure
[CVE-2025-8277](http://www.libssh.org/security/advisories/CVE-2025-8277.txt): Fix memory leak of ephemeral key pair during repeated wrong KEX

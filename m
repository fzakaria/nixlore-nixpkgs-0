From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n Vulnerable to LDAP Filter Injection in LDAP Node
Date: Thu, 26 Mar 2026 09:29:46 +0000
Message-ID: <503642.c4133041251@nixpkgs.nixlore.dev>
In-Reply-To: <503642@nixpkgs.nixlore.dev>
References: <503642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503642#issuecomment-4133041251
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by version updates:
- stable: https://github.com/NixOS/nixpkgs/pull/503684
- unstable: https://github.com/NixOS/nixpkgs/pull/503681

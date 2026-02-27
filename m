From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n Vulnerable to Stored XSS via Various Nodes
Date: Fri, 27 Feb 2026 16:10:47 +0000
Message-ID: <494734.c3973772889@nixpkgs.nixlore.dev>
In-Reply-To: <494734@nixpkgs.nixlore.dev>
References: <494734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494734#issuecomment-3973772889
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed by version updates:
- unstable: https://github.com/NixOS/nixpkgs/pull/494112
- stable: https://github.com/NixOS/nixpkgs/pull/494849

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n: Expression Sandbox Escape Leads to RCE
Date: Fri, 27 Feb 2026 16:09:33 +0000
Message-ID: <494737.c3973767028@nixpkgs.nixlore.dev>
In-Reply-To: <494737@nixpkgs.nixlore.dev>
References: <494737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494737#issuecomment-3973767028
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed by version updates:
- unstable: https://github.com/NixOS/nixpkgs/pull/494112
- stable: https://github.com/NixOS/nixpkgs/pull/494849

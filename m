From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n has Potential Remote Code Execution via Merge Node
Date: Fri, 27 Feb 2026 16:12:30 +0000
Message-ID: <494736.c3973781561@nixpkgs.nixlore.dev>
In-Reply-To: <494736@nixpkgs.nixlore.dev>
References: <494736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494736#issuecomment-3973781561
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed by version updates:
- unstable: https://github.com/NixOS/nixpkgs/pull/494112
- stable: https://github.com/NixOS/nixpkgs/pull/494849

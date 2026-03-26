From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n Vulnerable to SQL Injection in Data Table Node via orderByColumn Expression
Date: Thu, 26 Mar 2026 09:31:21 +0000
Message-ID: <503646.c4133050618@nixpkgs.nixlore.dev>
In-Reply-To: <503646@nixpkgs.nixlore.dev>
References: <503646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503646#issuecomment-4133050618
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by version updates:
- stable: https://github.com/NixOS/nixpkgs/pull/503684
- unstable: https://github.com/NixOS/nixpkgs/pull/503681

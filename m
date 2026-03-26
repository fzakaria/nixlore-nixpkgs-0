From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n Vulnerable to XSS via Binary Data Inline HTML Rendering
Date: Thu, 26 Mar 2026 09:43:02 +0000
Message-ID: <503650.c4133126843@nixpkgs.nixlore.dev>
In-Reply-To: <503650@nixpkgs.nixlore.dev>
References: <503650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503650#issuecomment-4133126843
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by version updates:
- stable: https://github.com/NixOS/nixpkgs/pull/503684
- unstable: https://github.com/NixOS/nixpkgs/pull/503681

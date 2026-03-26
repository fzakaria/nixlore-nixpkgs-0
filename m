From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n Vulnerable to Credential Theft via Name-Based Resolution and Permission Checker Bypass in Community Edition
Date: Thu, 26 Mar 2026 09:30:39 +0000
Message-ID: <503644.c4133046519@nixpkgs.nixlore.dev>
In-Reply-To: <503644@nixpkgs.nixlore.dev>
References: <503644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503644#issuecomment-4133046519
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by version updates:
- stable: https://github.com/NixOS/nixpkgs/pull/503684
- unstable: https://github.com/NixOS/nixpkgs/pull/503681

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n Has Multiple Remote Code Execution Vulnerabilities in Merge Node AlaSQL SQL Mode
Date: Thu, 26 Mar 2026 09:47:21 +0000
Message-ID: <503665.c4133156950@nixpkgs.nixlore.dev>
In-Reply-To: <503665@nixpkgs.nixlore.dev>
References: <503665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503665#issuecomment-4133156950
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by version updates:
- stable: https://github.com/NixOS/nixpkgs/pull/503684
- unstable: https://github.com/NixOS/nixpkgs/pull/503681

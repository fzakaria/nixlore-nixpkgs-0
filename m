From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gui-for-singbox: 1.21.0 -> 1.23.2
Date: Sun, 10 May 2026 14:55:57 +0000
Message-ID: <515082.r4259505541@nixpkgs.nixlore.dev>
In-Reply-To: <515082@nixpkgs.nixlore.dev>
References: <515082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515082#pullrequestreview-4259505541
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, tested the binary, looks good.
Just running the application without the added patch and dependencies seem to work when clicking around (no issues in the GUI, no extra logs), I haven't got to a webview or ran into issues with the path, so I can't confirm if those patches are good, but I believe you that they are needed.  

ZHF: #516381

Reviewed-by: gepbird <gepbird@users.noreply.github.com>

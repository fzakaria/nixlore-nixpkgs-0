From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `lazy-options.json`
Date: Fri, 12 Dec 2025 00:48:38 +0000
Message-ID: <460942.c3644424487@nixpkgs.nixlore.dev>
In-Reply-To: <460942@nixpkgs.nixlore.dev>
References: <460942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460942#issuecomment-3644424487
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you reproduce it?
Probably caused by https://github.com/NixOS/nixpkgs/pull/458605, but I'm not sure what is trying to reference it after being removed.

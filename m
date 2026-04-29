From: "greedoftheendless" <greedoftheendless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Wed, 29 Apr 2026 14:33:58 +0000
Message-ID: <511900.c4344703941@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4344703941
X-GitHub-Login: greedoftheendless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to memory limitations. Have 16 gigs of memory, nothing running in the background. After 30 minutes processs got terminated due to insufficient memory.

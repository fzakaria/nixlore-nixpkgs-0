From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Sun, 11 Jan 2026 19:16:52 +0000
Message-ID: <478145.c3735494118@nixpkgs.nixlore.dev>
In-Reply-To: <478145@nixpkgs.nixlore.dev>
References: <478145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478145#issuecomment-3735494118
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems related: https://github.com/Jackett/Jackett/issues/13967

It might be reasonable for us to skip such brittle tests individually.

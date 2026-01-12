From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Mon, 12 Jan 2026 07:13:53 +0000
Message-ID: <478676.r3649410190@nixpkgs.nixlore.dev>
In-Reply-To: <478676@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#pullrequestreview-3649410190
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The change is indeed necessary for `/sandbox` to work, thanks!

Please change the commit and pr message to:

 `claude-code: add socat and bubblewrap to enable sandboxing`
 
 And remove the duplicate line.

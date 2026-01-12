From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Mon, 12 Jan 2026 09:27:34 +0000
Message-ID: <478676.r3649844080@nixpkgs.nixlore.dev>
In-Reply-To: <478676@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#pullrequestreview-3649844080
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Changes look good, but you'll need to rebase over master now that https://github.com/NixOS/nixpkgs/pull/478697 is merged. This PR should have a single commit with a message like:

```
claude-code: add socat and bubblewrap to enable sandboxing
```

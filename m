From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable on darwin
Date: Tue, 06 Jan 2026 16:07:59 +0000
Message-ID: <477359.r3631487376@nixpkgs.nixlore.dev>
In-Reply-To: <477359@nixpkgs.nixlore.dev>
References: <477359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477359#pullrequestreview-3631487376
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is going to keep breaking on Wayland updates, and we're certainly not going to hold them back waiting for somebody to update the Darwin patches.  The only way to have this working sustainably is to work with upstream to get Darwin supported upstream.

In the meantime though, no objection to updating the patches.

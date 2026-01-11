From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/secshell: handle team with external membership
Date: Sun, 11 Jan 2026 16:07:48 +0000
Message-ID: <478851.c3734903141@nixpkgs.nixlore.dev>
In-Reply-To: <478851@nixpkgs.nixlore.dev>
References: <478851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478851#issuecomment-3734903141
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, implemented as-is would be the default *if we don't hear from you* (because that implies, the packages are in fact unmaintained). Now, that we have heard from you - which alternative would you prefer? There are some listed in the PR description, for example we could just add you as a direct maintainer to all the packages (from what I can tell it is actually you alone, not both of you, who does the maintenance work).

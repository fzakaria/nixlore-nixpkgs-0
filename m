From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: normalize "# added" comment
Date: Tue, 28 Oct 2025 07:37:32 +0000
Message-ID: <456324.c3455007268@nixpkgs.nixlore.dev>
In-Reply-To: <456324@nixpkgs.nixlore.dev>
References: <456324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456324#issuecomment-3455007268
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any such cleanup should be based on #456065, which I intend to review and merge within the next hours. From looking at that PR, I think the script can deal with both lower and uppercase here, so I don't think we actually need this change.

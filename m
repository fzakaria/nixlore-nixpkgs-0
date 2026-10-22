From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Thu, 22 Oct 2026 07:46:08 +0000
Message-ID: <567684.c6335562901@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#issuecomment-6335562901
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All fixed now. I also had to explicitly use mcp_1 in fast-mcp-slim, as it has been marked as broken for mcp_2 which is now the default.

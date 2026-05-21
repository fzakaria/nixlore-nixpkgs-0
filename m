From: "szucsitg" <szucsitg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: deprecate
Date: Thu, 21 May 2026 12:48:10 +0000
Message-ID: <522229.c4508400184@nixpkgs.nixlore.dev>
In-Reply-To: <522229@nixpkgs.nixlore.dev>
References: <522229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522229#issuecomment-4508400184
X-GitHub-Login: szucsitg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gemini-cli is not deprecated (yet) for enterprise customers, which is the only way to use currently fixed price model access with oauth credentials. hence the lack of full deprecation of the tool.
even in the linked github issue, there's a note: "Enterprise access remains unchanged"

also, AFAIK, antigravity CLI lacks ACP, which is required for decent IDE integration, such as Zed.

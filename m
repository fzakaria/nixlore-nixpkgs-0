From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Tue, 06 Jan 2026 18:37:15 +0000
Message-ID: <477422.c3715850777@nixpkgs.nixlore.dev>
In-Reply-To: <477422@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#issuecomment-3715850777
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't added anything to my own deployment, so I don't understand why it reports any issues with my instance 🤔

That's interesting, for example we don't specify `--tunnel` from nixpkgs and I assume you don't either but it n8n asks you to remove it.

> Do you want me to add those warning in the same PR ?

Release note warning should go in this PR as you did.

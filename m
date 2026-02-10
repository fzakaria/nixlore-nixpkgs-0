From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: copy monaco editor files into asset dir
Date: Tue, 10 Feb 2026 01:35:51 +0000
Message-ID: <488921.c3874826683@nixpkgs.nixlore.dev>
In-Reply-To: <488921@nixpkgs.nixlore.dev>
References: <488921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488921#issuecomment-3874826683
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, not required. They have a redirect in nginx to below assets, but we don't require that.

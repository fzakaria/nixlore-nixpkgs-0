From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix pnpmDeps.hash
Date: Thu, 29 Oct 2026 11:40:27 +0000
Message-ID: <580341.c6495670488@nixpkgs.nixlore.dev>
In-Reply-To: <580341@nixpkgs.nixlore.dev>
References: <580341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580341#issuecomment-6495670488
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this PR, I don't get a hash mismatch on unstable but on 26.05 on x86_64-linux (which the latest update was backported to) @gepbird

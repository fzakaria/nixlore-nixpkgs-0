From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.1
Date: Tue, 09 Sep 2025 01:16:30 +0000
Message-ID: <440990.c3268525874@nixpkgs.nixlore.dev>
In-Reply-To: <440990@nixpkgs.nixlore.dev>
References: <440990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440990#issuecomment-3268525874
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seaorm is an orm, it looks like this needs a database ?
Would you mind just disabling those two tests and adding the output of the failure as a comment above. At least if the build passes, people can test further.

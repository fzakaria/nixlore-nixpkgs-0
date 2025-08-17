From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse.plugins.matrix-synapse-ldap3: 0.2.2 -> 0.3.0
Date: Sun, 17 Aug 2025 00:04:45 +0000
Message-ID: <428928.c3193976920@nixpkgs.nixlore.dev>
In-Reply-To: <428928@nixpkgs.nixlore.dev>
References: <428928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428928#issuecomment-3193976920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update likely broke the tests on darwin. I don't know why we even build synapse for darwin. Does anyone run that?

From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Mon, 21 Jul 2025 13:42:14 +0000
Message-ID: <425912.r3038165069@nixpkgs.nixlore.dev>
In-Reply-To: <425912@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#pullrequestreview-3038165069
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For adding logic on top of lldap settings, please just document the relevant settings key in the `config.services.lldap.settings` freeform type, instead of introducing top-level options.

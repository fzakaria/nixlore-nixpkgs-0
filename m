From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Sat, 24 Oct 2026 09:01:45 +0000
Message-ID: <569250.c6382295646@nixpkgs.nixlore.dev>
In-Reply-To: <569250@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#issuecomment-6382295646
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of `NixOS default profile`, can we rename it to `NixOS generations` or `NixOS generations history`?

Thanks for reviewing! `NixOS generations` sounds clearer. I’ll update the default profile submenu label and the corresponding test assertions, while preserving distinct labels for named profiles.

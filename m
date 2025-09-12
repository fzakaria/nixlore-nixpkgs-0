From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lldap: File permissions problem for the new required `ldap_user_pass_file` option
Date: Fri, 12 Sep 2025 10:06:21 +0000
Message-ID: <438857.c3284653509@nixpkgs.nixlore.dev>
In-Reply-To: <438857@nixpkgs.nixlore.dev>
References: <438857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438857#issuecomment-3284653509
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~As for fixing it the correct way will be to use systemd’s credentials feature.~

EDIT: I commented here before seeing your PR.

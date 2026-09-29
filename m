From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Tue, 29 Sep 2026 07:11:40 +0000
Message-ID: <568163.rc4130624067@nixpkgs.nixlore.dev>
In-Reply-To: <568163.r5348953382@nixpkgs.nixlore.dev>
References: <568163@nixpkgs.nixlore.dev> <568163.r5348953382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568163#discussion_r4130624067
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix b/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix

Would you mind to move `src` under `version` attribute ? Otherwise looks good. Thank you very much.

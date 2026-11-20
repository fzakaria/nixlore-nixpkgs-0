From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix80.{server-mysql,server-pgsql,proxy-mysql,proxy-pgsql,proxy-sqlite,agent,agent2,web,plugins.{ember-plus,mongodb,mssql,postgresql}}: Init at 8.0.0
Date: Fri, 20 Nov 2026 23:27:56 +0000
Message-ID: <583646.c7053160413@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646#issuecomment-7053160413
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we aren't supposed to keep software in nixpkgs which goes EOL during a given release period

that means anything not supported past `2027.05` needs to be dropped now in time for the `2026.11` release

please comply 🙇‍♂️

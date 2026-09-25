From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlit-tui: use pymysql instead of mysql-connector
Date: Fri, 25 Sep 2026 08:05:12 +0000
Message-ID: <531545.c5829066369@nixpkgs.nixlore.dev>
In-Reply-To: <531545@nixpkgs.nixlore.dev>
References: <531545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531545#issuecomment-5829066369
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this is the case. The MySQL/MariaDB connector used is `pymysql` and not `mysql-connector`.

From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-connector-odbc: fix install phase
Date: Mon, 28 Sep 2026 19:31:38 +0000
Message-ID: <567881.c5877012725@nixpkgs.nixlore.dev>
In-Reply-To: <567881@nixpkgs.nixlore.dev>
References: <567881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567881#issuecomment-5877012725
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlite-connector-odbc, or unixodbcDriver.sqlite every-time trying to switch they break. 
Was trying to rewrite the installer. Checked on my local/github-runner, and it is successful to make the installer working.

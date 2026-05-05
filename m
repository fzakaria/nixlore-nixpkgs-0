From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache Airflow: Users with asset materialization permisssions could trigger Dags they had no access to
Date: Tue, 05 May 2026 11:57:31 +0000
Message-ID: <511464.c4378961243@nixpkgs.nixlore.dev>
In-Reply-To: <511464@nixpkgs.nixlore.dev>
References: <511464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511464#issuecomment-4378961243
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apache Airflow update to latest 3.2.1 was merged into staging in #511550 which should land into master soon and in the next stable 26.05, backporting to current stable 25.11 is hardly possible though it almost reached its EOL.

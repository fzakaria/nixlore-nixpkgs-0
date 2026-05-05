From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache Airflow: Sensitive Azure Service Bus connection string (and possibly other providers) exposed to users with view access
Date: Tue, 05 May 2026 11:58:43 +0000
Message-ID: <510501.c4378968464@nixpkgs.nixlore.dev>
In-Reply-To: <510501@nixpkgs.nixlore.dev>
References: <510501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510501#issuecomment-4378968464
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apache Airflow update to latest 3.2.1 was merged into staging in #511550 which should land into master soon and in the next stable 26.05, backporting to current stable 25.11 is hardly possible though it almost reached its EOL.

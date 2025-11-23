From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Sun, 23 Nov 2025 20:13:47 +0000
Message-ID: <455928.c3568296148@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#issuecomment-3568296148
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia Did you understand why the migration failed on your machine ? Even guarding this step under a change of package that has to be done by the user, if the migration is not possible it's a problem. Conversely if your migration failing was a one time thing maybe all this effort is not worth it.

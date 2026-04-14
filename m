From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_LibreNMS_versions_before_26.3.0_are_affected_by_an_authenti?= =?utf-8?q?cated_Cross-site_=E2=80=A6?=
Date: Tue, 14 Apr 2026 16:00:47 +0000
Message-ID: <509901.c4245358754@nixpkgs.nixlore.dev>
In-Reply-To: <509901@nixpkgs.nixlore.dev>
References: <509901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509901#issuecomment-4245358754
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 25.11 is not affected since the exploited config setting `rancid_repo_url` does not exist yet in 25.10.0 (the librenms version on 25.11)

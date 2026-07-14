From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Tue, 14 Jul 2026 14:49:57 +0000
Message-ID: <541022.c4970549627@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#issuecomment-4970549627
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breaking changes are made by ruamel. So if ruamel is updated, the format is broken.  We should align with upstream format so that users can use this package when contribute to fdroiddata.

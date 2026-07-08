From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Wed, 08 Jul 2026 10:59:52 +0000
Message-ID: <539560.c4914094958@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-4914094958
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there are [breaking changes](https://github.com/immich-app/immich/releases/tag/v3.0.0) introduced in version `3.0.0` so this might now be acceptable for release. Some people mentioned incompatibilities if the Android app version isn't the same so this might be fine. Also please make sure to read [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) before filing a backport.

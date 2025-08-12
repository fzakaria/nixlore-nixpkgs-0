From: "jeremystucki" <jeremystucki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] immich: 1.136.0 -> 1.137.3
Date: Tue, 12 Aug 2025 04:50:49 +0000
Message-ID: <432932.c3177687862@nixpkgs.nixlore.dev>
In-Reply-To: <432932@nixpkgs.nixlore.dev>
References: <432932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432932#issuecomment-3177687862
X-GitHub-Login: jeremystucki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immich 1.137.0 requires updating from Immich 1.132.0 or later.

In 24.11 we currently have 1.131.3, meaning a user updating from 24.11 to 25.05 will not be able to update without problems.

Is this considered a problem or do we expect everyone to be on 25.05 already?

edit: see the release notes of Immich 1.137.0 [here](https://github.com/immich-app/immich/releases/tag/v1.137.0).

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: add .patch files for user limit and banner removal
Date: Mon, 25 May 2026 03:10:39 +0000
Message-ID: <522925.rc3295878090@nixpkgs.nixlore.dev>
In-Reply-To: <522925.patch.fc9f1c91b2a2@nixpkgs.nixlore.dev>
References: <522925@nixpkgs.nixlore.dev> <522925.patch.fc9f1c91b2a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522925#discussion_r3295878090
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/mattermost-remove-free-banner.patch b/pkgs/by-name/ma/mattermost/mattermost-remove-free-banner.patch

Is there a smaller patch we can do here that will be easier to maintain, like a display: none !important?

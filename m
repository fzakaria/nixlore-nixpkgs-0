From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suwayomi-server: 2.1.1867 -> 2.3.2243
Date: Mon, 10 Aug 2026 01:48:38 +0000
Message-ID: <547514.c5235034280@nixpkgs.nixlore.dev>
In-Reply-To: <547514@nixpkgs.nixlore.dev>
References: <547514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547514#issuecomment-5235034280
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I have a note. Although it is "auto-migrated", the new basicAuth* variables are now changed. See the docs here: https://github.com/Suwayomi/Suwayomi-Server/wiki/Configuring-Suwayomi%E2%80%90Server#authentication

This means that the auth options *should* be updated. (used to say need, but that's not true. It is auto-migrated after all).

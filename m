From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: deal with data races in tests
Date: Tue, 07 Jul 2026 18:40:36 +0000
Message-ID: <537531.r4647955968@nixpkgs.nixlore.dev>
In-Reply-To: <537531@nixpkgs.nixlore.dev>
References: <537531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537531#pullrequestreview-4647955968
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, seems more robust, especially around timeouts (i had issues when running a vm test for another architecture)

Reviewed-by: alexandru0-dev <alexandru0-dev@users.noreply.github.com>

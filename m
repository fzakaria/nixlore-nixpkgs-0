From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Thu, 13 Aug 2026 08:26:57 +0000
Message-ID: <533027.r4924912055@nixpkgs.nixlore.dev>
In-Reply-To: <533027@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#pullrequestreview-4924912055
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some nits, the biggest thing for cleanliness is the lib.pipe call, the optionalAttrs are not that important

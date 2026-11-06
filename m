From: "womeier" <womeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocqPackages.base64: init at 0.1.1
Date: Fri, 06 Nov 2026 14:19:14 +0000
Message-ID: <584002.c6686991161@nixpkgs.nixlore.dev>
In-Reply-To: <584002@nixpkgs.nixlore.dev>
References: <584002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584002#issuecomment-6686991161
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`metarocq-utils` is only required for the `bytestring` type, so it shouldn't break with future `metarocq` versions.

From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Sat, 08 Nov 2025 08:00:20 +0000
Message-ID: <459543.r3437723863@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#pullrequestreview-3437723863
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This feels awfully similar to RFC146, so I think it either needs explicit approval by the categorization team or to be renamed to something like `cycloneDXComponentType` as suggested by @samueldr.

---

> I didn't add any release notes as I'm expecting this to cut too close to 25.11 so this should merge after branch-off.

Just remember to add them to 26.05 when the file gets created

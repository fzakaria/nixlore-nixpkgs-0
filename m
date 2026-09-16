From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmlsec: 1.3.7 -> 1.3.12, cleanup
Date: Wed, 16 Sep 2026 11:23:57 +0000
Message-ID: <560583.c5696651042@nixpkgs.nixlore.dev>
In-Reply-To: <560583@nixpkgs.nixlore.dev>
References: <560583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560583#issuecomment-5696651042
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems upstream doesn't assign CVEs anymore, but stuff like https://github.com/lsh123/xmlsec/commit/a3cbdc8f39dd608ddb4262e7f9d747c25249b6da, https://github.com/lsh123/xmlsec/commit/5e9453b59ead7a7b8f385bcf5355473bd33e9a32, https://github.com/lsh123/xmlsec/commit/5e9453b59ead7a7b8f385bcf5355473bd33e9a32 and others do look suspiciously security-shaped, adding tag.

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-headers: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 13:01:32 +0000
Message-ID: <595428.r6203153826@nixpkgs.nixlore.dev>
In-Reply-To: <595428@nixpkgs.nixlore.dev>
References: <595428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595428#pullrequestreview-6203153826
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified unchanged CA hash + new test (on master)

Version of the `.pc` file is not correct, but upstream has cleaned up its release procedure so it looks correct for the latest https://github.com/KhronosGroup/SPIRV-Headers/releases/tag/v1.202609.0 tag.

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>

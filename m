From: "aberter0x3f" <aberter0x3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-lemonlime: Fix license
Date: Thu, 17 Jul 2025 12:23:54 +0000
Message-ID: <426060.c3083868349@nixpkgs.nixlore.dev>
In-Reply-To: <426060@nixpkgs.nixlore.dev>
References: <426060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426060#issuecomment-3083868349
X-GitHub-Login: aberter0x3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the same time, https://github.com/Project-LemonLime/Project_LemonLime/blob/ca50c29921377b752a2503e200c099c1a13af37d/LICENSE doesn't have the "or later" clause.

The license text is the same, because it's a single license.

https://spdx.org/licenses/GPL-3.0-only.html

https://spdx.org/licenses/GPL-3.0-or-later.html

Look at the "Text" parts, and you'll see that they are exactly the same.

Therefore, the way to distinguish between "only" and "or later" is to look at the instructions in the comments at the beginning of the code.

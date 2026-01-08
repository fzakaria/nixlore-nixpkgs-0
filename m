From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: 0-unstable-2025-10-31 -> 0-unstable-2025-12-27
Date: Thu, 08 Jan 2026 13:52:45 +0000
Message-ID: <475611.c3723980774@nixpkgs.nixlore.dev>
In-Reply-To: <475611@nixpkgs.nixlore.dev>
References: <475611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475611#issuecomment-3723980774
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated and it seems that something has broken after these modifications:

```
error: You cannot include two different versions of nvim-treesitter, perhaps you included a legacy plugin together with a new one?
```

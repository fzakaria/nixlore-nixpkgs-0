From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost191: init at 1.91.0
Date: Wed, 13 May 2026 12:51:54 +0000
Message-ID: <517008.c4441168691@nixpkgs.nixlore.dev>
In-Reply-To: <517008@nixpkgs.nixlore.dev>
References: <517008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517008#issuecomment-4441168691
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boost python is broken here, and to fix it does trigger rebuild of all other versions, so let's open this on staging instead: #519782

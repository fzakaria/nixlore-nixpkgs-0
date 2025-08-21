From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Thu, 21 Aug 2025 14:01:19 +0000
Message-ID: <435345.c3210742601@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3210742601
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to still use the binary bootstrap on darwin and loong64, and added a comment explaining why they can't from-source bootstrap. Would love any comments on the changes if needed!

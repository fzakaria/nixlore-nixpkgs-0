From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:30:38 +0000
Message-ID: <459543.c3504498173@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3504498173
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kinda feels like the inverse of moving to by-name, right? Classifying something is arbitrary and we just moved away from categorizing stuff, only to move back to it in the form of `meta.type`. This feels like a mistake to me.

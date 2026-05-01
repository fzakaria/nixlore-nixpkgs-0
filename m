From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] linux_hardened: version update
Date: Fri, 01 May 2026 20:45:45 +0000
Message-ID: <515585.r4213347672@nixpkgs.nixlore.dev>
In-Reply-To: <515585@nixpkgs.nixlore.dev>
References: <515585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515585#pullrequestreview-4213347672
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We shouldn't add 6.18 here if it doesn't exist for hardened in the first place (also this change isn't enough for that).

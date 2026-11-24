From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: check for NULL after pool allocations
Date: Tue, 24 Nov 2026 11:33:08 +0000
Message-ID: <591635.r6038446047@nixpkgs.nixlore.dev>
In-Reply-To: <591635@nixpkgs.nixlore.dev>
References: <591635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591635#pullrequestreview-6038446047
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt this looks like a security patch? so should we merge this in since refind will stay in 26.11? We are too far in the release cycle to have it removed now.

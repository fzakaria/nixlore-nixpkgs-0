From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Tue, 06 Jan 2026 20:32:56 +0000
Message-ID: <466747.c3716224959@nixpkgs.nixlore.dev>
In-Reply-To: <466747@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#issuecomment-3716224959
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have submitted a PR to qbit_manage to change from bencodepy to bencode.py as well as included a patch which changes to bencode.py in case my PR doesn't get merged. The methods are the same for both of them so it is a drop in replacement.

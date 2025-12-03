From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 351 -> 352
Date: Wed, 03 Dec 2025 06:15:59 +0000
Message-ID: <466564.c3605267772@nixpkgs.nixlore.dev>
In-Reply-To: <466564@nixpkgs.nixlore.dev>
References: <466564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466564#issuecomment-3605267772
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andre4ik3 I found it relies on many util-linux commands. Could you check if util-linux should be added to the wrapper? https://github.com/search?q=repo%3Acockpit-project%2Fcockpit%20cockpit.spawn&type=code

From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_In_JetBrains_PyCharm_before_2025.3.2_a_DOM-based_XSS_on_Jup?= =?utf-8?q?yter_=E2=80=A6?=
Date: Tue, 10 Feb 2026 11:38:38 +0000
Message-ID: <488993.c3877071973@nixpkgs.nixlore.dev>
In-Reply-To: <488993@nixpkgs.nixlore.dev>
References: <488993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488993#issuecomment-3877071973
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll do a manual backport for 25.11; it's a bit more complicated due to the changes in structures & the fact we dropped community-bin. 

I'll try to update that to, if there's still a binary release, otherwise I'll mark it unsafe, is that the correct thing to do?

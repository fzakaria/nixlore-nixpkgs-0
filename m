From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nordic: artifacts on expandable buttons of the top bar menu
Date: Sun, 03 Aug 2025 20:12:43 +0000
Message-ID: <428390.c3148672048@nixpkgs.nixlore.dev>
In-Reply-To: <428390@nixpkgs.nixlore.dev>
References: <428390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428390#issuecomment-3148672048
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the bug in branch release-25.05.

The fixes is to update to a new version of nordic. See https://github.com/NixOS/nixpkgs/pull/430733

https://github.com/user-attachments/assets/0b11ef6d-14c7-4a1f-851f-dfffad56f621

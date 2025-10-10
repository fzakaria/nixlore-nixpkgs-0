From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] poco: apply patch for CVE-2025-6375
Date: Fri, 10 Oct 2025 14:32:10 +0000
Message-ID: <448540.c3390492645@nixpkgs.nixlore.dev>
In-Reply-To: <448540@nixpkgs.nixlore.dev>
References: <448540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448540#issuecomment-3390492645
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I'm checking again what the other commit is, that you had previously: This commit is from another security type issue, mentioned in the release notes: https://github.com/pocoproject/poco/releases/tag/poco-1.14.2-release / https://github.com/pocoproject/poco/issues/4926. We probably need both? I don't find tho if that one also has a CVE. I'm sorry for not catching that earlier

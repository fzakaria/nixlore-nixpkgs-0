From: "KMalone42" <KMalone42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] genoffice: init at 0.12.29
Date: Tue, 10 Nov 2026 15:44:22 +0000
Message-ID: <578113.c6771846193@nixpkgs.nixlore.dev>
In-Reply-To: <578113@nixpkgs.nixlore.dev>
References: <578113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578113#issuecomment-6771846193
X-GitHub-Login: KMalone42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
Thanks for the review. I had used electron_43 as the dependency here since that version was closest to the version used in genoffice upstream. Swapped to 44 as suggested.

Since PR creation there was a new minor release. idk the rules about this but i've edited my commits to use the latest release.

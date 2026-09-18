From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang-server: 0.2.10 -> 0.3.0
Date: Fri, 18 Sep 2026 13:58:58 +0000
Message-ID: <561788.c5731061008@nixpkgs.nixlore.dev>
In-Reply-To: <561788@nixpkgs.nixlore.dev>
References: <561788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561788#issuecomment-5731061008
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where do you find the eval results? Also this is probably because the native ms build system uses xml

https://github.com/user-attachments/assets/53041db6-5cb9-4743-a3a9-523dcbdd17b3

https://github.com/user-attachments/assets/5ef3612c-b0df-4929-91f9-7ea061ee512a

https://github.com/user-attachments/assets/66169808-7813-4f22-98c1-a911a5f6b8c3

----

> Doesn’t arch have minimal oversight of packages though?

AUR yes, `core` no. This package is in `extra`, which is somewhere in between. I used https://repology.org/project/xmlstarlet/versions to locate the Arch package.

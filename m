From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shaderc: use correct dependency revisions
Date: Wed, 20 Aug 2025 11:23:01 +0000
Message-ID: <435018.c3205753091@nixpkgs.nixlore.dev>
In-Reply-To: <435018@nixpkgs.nixlore.dev>
References: <435018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435018#issuecomment-3205753091
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had originally implemented this by parsing the DEPS file from google/shaderc, before realizing that IFD isn't allowed in nixpkgs.

Could you add this as updateScript if you have already written the extraction code?

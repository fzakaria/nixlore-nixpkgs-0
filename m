From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 3.1.12 -> 3.6.6
Date: Wed, 08 Apr 2026 23:56:14 +0000
Message-ID: <508116.c4210490441@nixpkgs.nixlore.dev>
In-Reply-To: <508116@nixpkgs.nixlore.dev>
References: <508116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508116#issuecomment-4210490441
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elfenermarcell Im kinda stuck at this issue. Basically the build now fails because it says that the "jpackage" task in the project "application" doesnt exist. It clearly does however. I suspect its a weird order of operation for the evaluation thing. 
I dont know enough about Gradle to understand what this is and how it works. But something odd is happening.

Could you take a look? Would highly appreciate it.

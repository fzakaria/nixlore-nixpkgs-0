From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: unable to use gpu acceleration
Date: Fri, 31 May 2024 10:53:06 +0000
Message-ID: <315443.c2141763330@nixpkgs.nixlore.dev>
In-Reply-To: <315443@nixpkgs.nixlore.dev>
References: <315443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315443#issuecomment-2141763330
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

I can look into it what we can do as I get time. But -- I'm the only maintainer for Floorp and currently don't really have time due to university and $dayjob, thus I cannot promise any timeline unfortunately.

But first, more information is needed anyway.
Can you provide some more information about your system please? E.g. GPU, drivers would be most interesting.
Also, does Floorp log anything relevant when started via a shell? 

Please also test with vanilla Firefox, as that might yield relevant information too.

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libreoffice-fresh: 25.8.2.2 -> 26.2.1.2, libreoffice-still: 25.2.6.2 -> 25.8.5.2, libreoffice-collabora: 25.04.1-1 -> 25.04.9-4
Date: Mon, 23 Mar 2026 02:33:56 +0000
Message-ID: <502046.c4107602654@nixpkgs.nixlore.dev>
In-Reply-To: <502046@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046#issuecomment-4107602654
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
xmltesttools.cxx:134:Assertion
Test name: testExplodedPdfHindi::TestBody
assertion failed
- Expression: xmlXPathNodeSetGetLength(pXmlNodes) > 0
- In <>, XPath '/office:document/office:body/office:drawing/draw:page/draw:g/draw:frame[3]/draw:text-box/text:p[@text:style-name='P4'][1]' not found
```
(x86_64-linux)

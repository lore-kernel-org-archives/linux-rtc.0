Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.16.62.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071096;
	b=USu2sgCP9iYf5kwzRa9WdAzkKOJy6IHkeVpaW4MC2/9uBn34xlca1RgUtExPS7TgAMxH
	 8tyPfd3CKwLEj6TPYbCR8c0vUzQGDU13GGxpUP/+bvO560zwHnFYeUfAUSvI+ieCX6rYt
	 k5K+5x4rdKBb7hzfbtHYUcAwsI+dy4z6eGIniadJULDhvwiwdeNTdoqJA4vaDReBo/bly
	 wqoKF7I9uX/94QWyUjKC6C3chXhzREf8ZSqgSLVkCGmKnJZy7Ql4ZnVxarSn7Gl6x4Gvu
	 q6TrXVZ5c3VBrsqzwl4gABJfj4ZijWcif7iyTsqtROS0IYUUIGHwg3LJgV1rP+uDrCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071096;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=ilVgsSIKmIuZXfSIBqfJEcpZYLTEfd5NG23tWUquJRU=;
	b=0tQUDaAq0copZ4rZci4sLuOyHtZ1kB3W5gyffqO0oBGnzN2DQJ5YCKfBat0O6k6fGSne
	 oerKcwAXvTIKfEjlCSZGKWyeWRxyNo+AlmzaoICb2OVkqVpuIrpinX4WF3wwZJ/kSExVo
	 aaSuPHCvG8sy7Hs5HCoYMm4SGhd1LcFDaIxxdh15qLrQ2njzrNf/G+YWXsp4ZIoO4IgH8
	 MQGBRmC0+dpqETHrWzxsWgOMD06ZApy7OmXoAi7lx74awC3+pN5q6rEIT8PiIbAqWGKW5
	 Wm7ThjSTiUEtqhiibXJBPN9zYUJ3N/JQQVCCjNGHD/Vajxt8E5YBkHIQCpnJuUJZ7zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-pet-hotel.jp;
	spf=pass smtp.mailfrom=blh4s.4306177.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=GDwI9U9t;
	arc=none smtp.remote-ip=160.16.62.121
Received: from blh4s.4306177.manager.combzmail.jp (blh4s.4306177.manager.combzmail.jp [160.16.62.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74709606A31A
	for <linux-rtc@vger.kernel.org>; Thu, 24 Dec 2026 00:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74709606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-pet-hotel.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.4306177.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=GDwI9U9t
Received: by blh4s.4306177.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jvq685x4sz1P; Thu, 24 Dec 2026 00:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1798070567; x=1798099367;
 bh=ilVgsSIKmIuZXfSIBqfJEcpZYLTEfd5NG23tWUquJRU=;
 b=GDwI9U9tiMXRUqY0eTwvgInT3g7g6VIW7bIMZwCcyEnAEpDM0xdoBWJsd7a3HSAybcqfN/AMQ
 /rdAhSplFG0pIzk9EpHrJNSyIKTRXk1DMzRX518+zMW+lc+NDGTzvTGxbir8fJvULCm+0cKKp6R
 dxHyT2SV26p4DjJEaKZc6fqN0Gq9WUVdiiGc/4HRLjdt2gpLv3F2n+wdXHA8Jo+piz89fm3uYDq
 txn7sgl4k6DOKuc44kHrZUJQDw7PnGZUwX7+qIbwTNVzqTun+OCz5ujfgg7HP2Hma19/a6qxa0G
 x1m64EuuhYq9Q6L4olfMS6BshOWOJg2B9b7bQ1RZtp/g==
Content-Transfer-Encoding: base64
X-Listid: Publication-1b05ff281bfa4632aaf9c4ddf84a01f9
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 a30u49679n8f19a57cb5c920c9a0c5a6435x81e26c9eee42i7ca188fl-1e4574e76534
From: =?UTF-8?B?5pel5pys44Oa44OD44OI44Ob44OG44Or5Y2U5Lya?=
 <info@j-pet-hotel.jp>
To: linux-rtc@vger.kernel.org
Subject: =?UTF-8?B?44Oa44OD44OI44Ob44OG44Or44Gu5paw6KaP44Kq?=
 =?UTF-8?B?44O844OK44O85Yuf6ZuG?=
Message-ID: <1NB4yeHaWBcnTJYAZGMCrf-1798070545058@j-pet-hotel.jp>
Date: Thu, 24 Dec 2026 00:02:24 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgArjgIDlnLDln5/jgafmhJvniqzjgpLlronlv4PjgZfjgabpoJDjgZHjgonjgozjgosK
44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw5LqL5qWt44KS5aeL44KB44G+
44Gb44KT44GL44CCCuOAgArjgIAK44CA4pag44CA44OV44Op44Oz44OB44Oj44Kk44K644K344K5
44OG44Og6Kqs5piO5Lya44CA4pagCuOAgArjgIDjgIDjgIDmhJvniqzlrrbjga7jgqrjg7zjg4rj
g7zlpJrmlbDvvIEK44CA44CA44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw
44K144Ot44OzIOKAnE9ORSBMVUtF4oCdCuOAgOOAgOOAgOKAu+e1jOmok+OChOizh+agvOOBjOeE
oeOBj+OBpuOCguWni+OCgeOCieOCjOOBvuOBmQrjgIAK44CA4pag44CA6ZaL5YKs5pa55byPCuOA
gOOAgOOAgOOCquODs+ODqeOCpOODs++8iOeUs+i+vOW+jOOBq+WPguWKoOaWueazleOCkuOBlOah
iOWGhe+8iQrjgIAK44CA4pag44CA5pel56iLCuOAgOOAgOOAgDHmnIg55pel77yI5Zyf77yJMTI6
MzAtMTM6MzAK44CA44CA44CAMeaciDEx5pel77yI5pyI77yJMTE6MDAtMTM6MDAK44CA44CA44CA
MeaciDEx5pel77yI5pyI77yJMTM6MDAtMTQ6MDAKCuOAgOKWoOOAgOWumuWToQrjgIDjgIDjgIDl
kITlm54g6ZmQ5a6aNeWQjQrjgIAK44CA4pag44CA44GU6KaW6IG044O76Kmz57Sw44Gv44GT44Gh
44KJCuOAgOOAgOOAgGh0dHBzOi8vb25lbHVrZS1mYy13ZWJpbmFyLmpwL2xwLwrjgIAK44CACuOA
gOOBiuS4luipseOBq+OBquOCiuOBvuOBmeOAggrjgIAK44CA44Oa44OD44OI44Ob44OG44Or44O7
44OI44Oq44Of44Oz44Kw44K144Ot44Oz44GuCuOAgOODleODqeODgeODo+OCpOOCuuiqrOaYjuS8
muOBruOBlOahiOWGheOBp+OBlOOBluOBhOOBvuOBmeOAggoK44CA44Oa44OD44OI44Ob44OG44Or
44Go44OI44Oq44Of44Oz44Kw44K144O844OT44K544KS5o+Q5L6b44GZ44KLCuOAgE9ORSBMVUtF
77yI44Ov44Oz44Or44O844Kv77yJCuOAgArjgIDjg6/jg7PjgaHjgoPjgpPjgYzlpb3jgY3jgZnj
gY7jgovlibXmpa3ogIXjgYwK44CA44Oa44OD44OI44Ob44OG44Or44Gr6aCQ44GR44Gf44Go44GN
44Gr5oSf44GY44GfCuOAgOS4jeWuieOChOaAneOBo+OBn+OBk+OBqOOCkuaWveioreOBpeOBj+OC
iuOBq+a0u+OBi+OBl+OBpuOBhOOBvuOBmeOAggrjgIAK44CACuOAgOS+i+OBiOOBsOODr+ODs+OB
oeOCg+OCk+OBjOaziuOBvuOCi+OBqOOBjeOBq+OAgeWwkeOBl+OBp+OCggrjgIDluoPjgY/jgIHl
v4PlnLDjgojjgY/pgY7jgZTjgZfjgabmrLLjgZfjgYTjgajjgYTjgYbmgJ3jgYTjgYvjgokK44CA
6YmE44Gu44Ky44O844K444Gn44Gv44Gq44GP44Kq44O844OA44O844Gn6IG35Lq644GV44KT44Gr
CuOAgOOAjOOBiumDqOWxi+OAjeOCkuS9nOOBo+OBpuOBhOOBn+OBoOOBhOOBpuOBhOOBvuOBmeOA
ggrjgIAK44CA44Gd44GG44GX44Gf5oSb54qs5a6255uu57ea44Gu44GN44KB57Sw44GL44GE44K1
44O844OT44K544GM5pSv5oyB44GV44KMCuOAgOWIqeeUqOOBl+OBn+aWueOBr+mrmOOBhOeiuueO
h+OBp+ODquODlOODvOODiOOBl+OBpuOBj+OCjOOBvuOBmeOAggrjgIAK44CACuOAgOaXpeacrOOB
p+OBr+OBhOOBvuOChOOAjDjkuJbluK/jgasx5LiW5biv44CN44GM44Oa44OD44OI44KS6aO844GG
44G+44Gn44GrCuOAgOWil+OBiOOBpuOBjeOBvuOBl+OBn+OBjOOAgeODmuODg+ODiOODm+ODhuOD
q+OBr+OBvuOBoOOBvuOBoOW6l+iIl+aVsOOBjArjgIDotrPjgorjgabjgYTjgarjgYTjgZ/jgoHj
gIHku4rlvozjgoLmiJDplbfjgYzmnJ/lvoXjgafjgY3jgb7jgZnjgIIK44CACuOAgArjgIDjgZPj
gZPjgb7jgafjgZPjga7mlofnq6DjgpLoqq3jgb7jgozjgZ/jgajjgYTjgYbjgZPjgajjga/jgIEK
44CA44GC44Gq44Gf44KC44Ov44Oz44Gh44KD44KT44GM5aSn5aW944GN44Gq44Gu44Gn44Gv44Gq
44GE44Gn44GX44KH44GG44GL44CCCuOAgArjgIDjg6/jg7Pjg6vjg7zjgq/jga5GQ+OCquODvOOD
iuODvOanmOOCguaEm+eKrOWutuOBjOWkmuOBj+OAgeS4reOBq+OBrwrjgIDjgZToh6rouqvjgYzl
iKnnlKjogIXjgaDjgaPjgZ/jgIHjgajjgYTjgYbmlrnjgoLjgYTjgonjgaPjgZfjgoPjgYTjgb7j
gZnjgIIK44CACuOAgOiqrOaYjuS8muOBq+OBpuips+OBl+OBhOODk+OCuOODjeOCueODouODh+OD
q+OCkuOBiuS8neOBiOOBl+OBvuOBmeOBruOBp+OAgQrjgIDmlrDopo/kuovmpa3jgpLmjqLjgZfj
gabjgYTjgovmhJvniqzlrrbjga7ntYzllrbogIXmp5jjga8K44CA44GT44Gu5qmf5Lya44Gr44Gc
44Gy44GU5Y+C5Yqg44GP44Gg44GV44GE44CCCuOAgArjgIDlnLDln5/jga7jg5rjg4Pjg4jjg6nj
gqTjg5XjgpLosYrjgYvjgavjgZfjgIHmhJvniqzjgYzlronlv4PjgZfjgaYK44CA6YGO44GU44Gb
44KL56m66ZaT44KS5LiA57eS44Gr44Gk44GP44Gj44Gm44GE44GN44G+44GX44KH44GG44CCCuOA
gArjgIAK44CA4pag44CA44OV44Op44Oz44OB44Oj44Kk44K644K344K544OG44Og6Kqs5piO5Lya
44CA4pagCuOAgArjgIDjgIDjgIDmhJvniqzlrrbjga7jgqrjg7zjg4rjg7zlpJrmlbDvvIEK44CA
44CA44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw44K144Ot44OzCuOAgOOA
gOOAgOKAnE9ORSBMVUtF77yI44Ov44Oz44Or44O844Kv77yJ4oCdCuOAgArjgIDilqDjgIDjgZTo
ppbogbTjga/jgZPjgaHjgokK44CA44CA44CAaHR0cHM6Ly9vbmVsdWtlLWZjLXdlYmluYXIuanAv
bHAvCuOAgAoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKgrmnKzjg6Hjg7zjg6vjga7jgZTkuI3opoHjgarmlrnjgavj
ga/lpKflpInjgZTov7fmg5HjgpLjgYrjgYvjgZHjgYTjgZ/jgZfjgb7jgZfjgZ/jgIIK44GK5omL
5pWw44GK5o6b44GR44GX44G+44GZ44GM44CB44Oh44O844Or5LiN6KaB44Gu44GK5omL57aa44GN
44GvCuS4i+iomFVSTOOCiOOCiuOBiumhmOOBhOOBhOOBn+OBl+OBvuOBmeOAggo844Oh44O844Or
5YGc5q2i44OV44Kp44O844OgPgrjgIBodHRwczovL29uZWx1a2UtZmMtd2ViaW5hci5qcC9tYWls
LwoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKgrml6XmnKzjg5rjg4Pjg4jjg5vjg4bjg6vljZTkvJrmoKrlvI/kvJrn
pL4K5oSb55+l55yM5ZCN5Y+k5bGL5biC5Y2D56iu5Yy65YaF5bGxM+S4geebrjktMjMgM0YKVEVM
OjA1Mi03ODQtODQxNgoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKgo=

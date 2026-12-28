Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.45.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436196;
	b=e434BDUKame629eRnJPvFwX6hfJ5GMhhkSTeF/zasujs6bjhDHnq+K2x7SCtgkihYEH7
	 cUjiz4kprAwwtG/hxj2PVZI4JAKc1js4PT9TB6aok6QsM8744aUzNYW9QaWDDTzTWfA/+
	 AqLqEcbVRKZKBWm3pQo6xF3OvP5Ap+Eu6NU4yxzXeyF72HqBAkATVwqzeE9kaGjNaqzpv
	 25GStt0tHkck8Sk2Uk6cOhNzjnm+EGz6SzmI6plJN2ea50fRON5iNgqlWYbH1VfSQYXlz
	 C7uZ5z2v54WAfTr0q6Hg4Ho3+QammwmGDnAYOg+3/xOMlP7z9+oIRaSNyq3nxb5kCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436196;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=lpKD11I/P/QGy+cjUhecD8fkT/2nCr10f0a98u6bFag=;
	b=slsHLrlMF5zpswP33ZsxXHooI4d2YEmj1gsRnHMrHT60XgTNgqi+v3MDHTkEsUO0+5zS
	 iUMabx8EhC2jzu6vXMYfahvYsybq3JB06+MQXRfFdNHp/8EOPoIJNYlOsE2OJiuiK2R0h
	 fSrv9+131sYHu9I463hr4QrxfiN9lgumwES67B8V3zDeqRy0HPi1EblQFO0UpLG75lArD
	 0xYsRoHasguxfVkbSg5jHHgwSRyYocHD9gMh0YBrXohmMfx/LjZ/q8imHTPWf0dB+zwK0
	 E1fqtaNsW1aipxZpgnQxhNNtw/kcCIuEcoleGVbJwocNZj3xluuLbu5cfq6Krzv23sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fc-seminar-online.jp;
	spf=pass smtp.mailfrom=blh4s.11297.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=c1RuzFKs;
	arc=none smtp.remote-ip=182.48.45.91
Received: from blh4s.11297.manager.combzmail.jp (blh4s.11297.manager.combzmail.jp [182.48.45.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2A2606A689
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 05:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2A2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fc-seminar-online.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.11297.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=c1RuzFKs
Received: by blh4s.11297.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jyQ7J10S9z1K; Mon, 28 Dec 2026 05:36:28 +0000 (UTC)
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
 q=dns/txt; s=tps-dkim; t=1798435761; x=1798464561;
 bh=lpKD11I/P/QGy+cjUhecD8fkT/2nCr10f0a98u6bFag=;
 b=c1RuzFKs70JGjHRJvQ7tg+mvBEI5SNR82HEGJB/nK0OLH6yuiGih5soRkxLVPGzW29MLTityA
 8ZDFaUfxC8hpOs1ObQIkMLmxFOAm+caHgd2zjZovXPJgSjwHhpSggCWP3+sEGpPp8yYzWuPFXJu
 EnGly9vWYT1gxa/nHgGbWqTrIaiZI389Amm9ItPi13Z4UzKB3ooCC+U7vWnTBN8/zwHzeKu5Ga5
 4pa7RPvf9fQAVgAHkJy/tQT+P7uAUMmkIZ267eKIC1WmCjnN/4hZbvfeNTdvoXRrKxaqu9liQM6
 2GEZIKpjgf68Zo6vVRvh2zDdZekf+kyd+EsKkqFMPrBQ==
Content-Transfer-Encoding: base64
X-Listid: Publication-ee88248476234bee8c7a842ad801fb6d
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
From: =?UTF-8?B?5bCx5Yq056e76KGM5pSv5o+05LqL5qWtIOiqrA==?=
 =?UTF-8?B?5piO5Lya?= <info@fc-seminar-online.jp>
To: linux-rtc@vger.kernel.org
Subject: =?UTF-8?B?6Zqc5a6z6ICF44Gu5bCx5Yq044KS5pSv5o+044CC?=
 =?UTF-8?B?5paw6KaP6ZaL5qWt44OR44O844OI44OK44O85Yuf?= =?UTF-8?B?6ZuG?=
Message-ID: <73Grhb6Z5vgdAWg6Ry5Ovb-1798435625398@fc-seminar-online.jp>
Date: Mon, 28 Dec 2026 05:27:05 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOW6leWgheOBhOekvuS8mumcgOimgeOBqOOAgeWFrOeahOe1puS7mOOBq+WfuuOBpeOB
jwrjgIDlronlrprnmoTlj47nm4rjg6Ljg4fjg6vjgpLjgoLjgaQK44CACuOAgOWOmuWKtOecgeio
seiqjeWPryDjgIzlsLHlirTnp7vooYzmlK/mj7TjgI3kuovmpa3jga4K44CA5paw6KaP6ZaL5qWt
44OR44O844OI44OK44O844KS5Yuf6ZuG44GX44Gm44GE44G+44GZ44CCCuOAgArjgIAK44CA4peH
77yR44Ko44Oq44Ki77yR5LyB5qWt5qeY6ZmQ5a6a44Gu44Ko44Oq44Ki44OR44O844OI44OK44O8
5Yi244Go44Gq44KK44G+44GZ4peHCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gJzli5/pm4bjgqjjg6rjgqLjgJwK44CA44CA44CA5YyX5rW36YGT77yP6Z2S5qOu55yM77yP5bKp
5omL55yM77yP5a6u5Z+O55yM77yP56eL55Sw55yM77yP5bGx5b2i55yM77yP56aP5bO255yMCuOA
gOOAgOOAgOiMqOWfjuecjO+8j+agg+acqOecjO+8j+e+pOmmrOecjO+8j+WfvOeOieecjO+8j+WN
g+iRieecjO+8j+adseS6rOmDve+8j+elnuWliOW3nQoK44CA44CA44CA5paw5r2f55yM77yP5a+M
5bGx55yM77yP55+z5bed55yM77yP56aP5LqV55yM77yP5bGx5qKo55yM77yP6ZW36YeO55yM77yP
6Z2Z5bKh55yM77yP5oSb55+l55yMCgrjgIDjgIDjgIDkuInph43nnIzvvI/mu4vos4DnnIzvvI/k
uqzpg73lupzvvI/lpKfpmKrlupzvvI/lhbXluqvnnIzvvI/lkozmrYzlsbEK44CA44CA44CA6bOl
5Y+W55yM77yP5bO25qC555yM77yP5bKh5bGx55yM77yP5bqD5bO255yM77yP5bGx5Y+j55yMCgrj
gIDjgIDjgIDlvrPls7bnnIzvvI/pppnlt53nnIzvvI/mhJvlqpvnnIzvvI/pq5jnn6XnnIwK44CA
44CA44CA56aP5bKh55yM77yP5L2Q6LOA55yM77yP6ZW35bSO55yM77yP54aK5pys55yM77yP5aSn
5YiG55yM77yP5a6u5bSO55yM77yP6bm/5YWQ5bO277yP5rKW57iE55yMCuOAgArilI/ilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIEK4pSDIOWOmuWKtOecgeioseiqjeWPr+S6i+alreOAgO+8oDEv
MjYo54GrKSBab29t6ZaL5YKsCuKUl+KUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKU
geKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgQrjgIAK44CA
44CA44CA44CA44CAICAgIOKIkuOAgO+8keOCqOODquOCou+8keS8gealrSDpmZDlrprjgIDiiJIK
44CACuOAgOOAgOOAgOOAgOOAgOOAgOWkp+S6uuOBrueZuumBlOmanOWus+OBruWDjeOBj+OCkuaU
r+aPtOOBmeOCiwrjgIAg5bCx5Yq056e76KGM5pSv5o+05LqL5qWt44CM44OH44Kj44O844Kt44Oj
44Oq44KiIElU44Ko44Kt44K544OR44O844OI44CNCuOAgArjgIDjgIDjgIDjgIDjgIDjgIAg5paw
6KaP6ZaL5qWt44OR44O844OI44OK44O85Yuf6ZuG6Kqs5piO5LyaCuOAgOOAgOOAgOOAgOOAgGh0
dHBzOi8vZGVjb2JvY28tZmMuanAvZGNhcmVlci1pdC8KCuOAgOOAgOOAgOOAgOOAgOOAgOOAgOOA
gCDjgIDjgIDigJUg5o+Q5L6bIOKAlQrjgIDjgIDjgIDjgIDjgIDjgIAg44CA44OH44Kz44Oc44Kz
44OZ44O844K55qCq5byP5Lya56S+CuOAgAotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCuOAgArjgIAK44CA44GE44Gk44KC44GK5LiW6Kmx
44Gr44Gq44KK44G+44GZ44CCCuOAgOOAgArjgIDljprlirTnnIHoqo3lj6/jga7jgIzlsLHlirTn
p7vooYzmlK/mj7Tkuovmpa3jgI3jga4K44CA5paw6KaP6ZaL5qWt44OR44O844OI44OK44O844KS
5Yuf6ZuG44GZ44KLCuOAgArjgIDjgqrjg7Pjg6njgqTjg7PoqqzmmI7kvJrjga7jgZTmoYjlhoXj
gavjgaTjgY3jgZTpgKPntaHlt67jgZfkuIrjgZLjgb7jgZfjgZ/jgIIK44CACuOAgArjgIDmnKzk
uovmpa3jga/jgIHlhaznmoTntabku5jjgavln7rjgaXjgY/lronlrprnmoTjgarlj47nm4rjg6Lj
g4fjg6vjgagK44CA56S+5Lya6ZyA6KaB44Gu5ouh5aSn44Go5Yi25bqm44Gu5pSv44GI44Gr44KI
44KK44CBCuOAgOaZr+awl+WkieWLleOBruW9semfv+OCkuWPl+OBkeOBq+OBj+OBhOOBqOOBleOC
jOOBpuOBhOOBvuOBmeOAggrjgIAK44CACuOAgOeJueWIpeOBqualreeVjOe1jOmok+OBr+S4jeim
geOBp+OAgeacque1jOmok+OBi+OCieOBp+OCguWuieW/g+OBl+OBpgrjgIDjgrnjgr/jg7zjg4jj
gYTjgZ/jgaDjgZHjgovjgrXjg53jg7zjg4jkvZPliLbjgpLjgZTnlKjmhI/jgZfjgabjgYrjgorj
gb7jgZnjgIIKCuOAgOips+e0sOOBr+OBk+OBoeOCie+8nuOAgGh0dHBzOi8vZGVjb2JvY28tZmMu
anAvZGNhcmVlci1pdC8K44CACuOAgArjgIDkuK3plbfmnJ/jgafohbDjgpLmja7jgYjjgablj5bj
gorntYTjgoHjgovjgIHmlrDjgZ/jgarjg5Pjgrjjg43jgrnjgpLjgYrmjqLjgZfjga7mlrnjga8K
44CA44Gc44Gy44GT44Gu5qmf5Lya44Gr44Kq44Oz44Op44Kk44Oz6Kqs5piO5Lya44KS44GU6KaW
6IG044GP44Gg44GV44GE44CCCuOAgArilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIEK44CA5bCx5Yq056e76KGM5pSv5o+05LqL5qWt44CARkPoqqzmmI7kvJrkuovli5nlsYAK44CA
6Zu76Kmx77yaMDEyMC04ODktODU5CuOAgOS9j+aJgO+8muadseS6rOmDveS4reWkruWMuumKgOW6
pzctMTMtNgrigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXi
gJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJUK44CA5pys44Oh44O8
44Or44Gu44GU5LiN6KaB44Gq5pa544Gr44Gv5aSn5aSJ44GU6L+35oOR44KS44GK44GL44GR44GE
44Gf44GX44G+44GX44Gf44CCCuOAgOS4i+iomOOCouODieODrOOCueOCiOOCiuOAgeOBiuaJi+e2
muOBjeOCkuOBiumhmOOBhOOBhOOBn+OBl+OBvuOBmeOAggrjgIDilJfjgIBodHRwczovL2RlY29i
b2NvLWZjLmpwL21haWwvCuKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKU
geKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgQo=

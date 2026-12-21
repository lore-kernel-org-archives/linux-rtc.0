Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.36.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815847;
	b=zqYCa2LvEZoLPFC3muAgLJOly1Fm2YCFlKBzHrFfpVH7u9x5Z1t3Gel/6VJjB79G2HZj
	 0Vv0Wb+glmvqg9G5Ms8shy289UcAH6yXBdYl6vM9GrYOSG5klN/dXrbzkxuHlv1tGB5/Y
	 kciF897Wsz7WzX42rSlxU4SV1lxGjIs4DZXsImT8Xx092sdkiSEvN3elCorpQSTW5TdOi
	 vmJn4A7KDbq9Ys1NGwRkszB0o5Le+LYr4rJz67PWbbR8g3FDn8hEoNdNaY1xYKsoyZ9a7
	 0hVuZbwH2Lec4xt+JZs+oxp1amdb4kZsw58ZzLcgXC0sIFIKUvSKRccoDJm2NAk0B4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815847;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=36FTMHC+KEAGznuwAgVRlOEMl+TaXvq8TN4si/ld0yQ=;
	b=XYz+PDq1Lei3TNX8OcVCJvfn1gRk8fGJrFT03+0KBPe5qJL6wTyjHh1g8U81bn/w/xUv
	 obG/3g8zFQciVpnR0pORJ7ZetLlZCT5civepnzLJALV/s/od/9iPziz7VBdL06oer1dvp
	 qtyD8vi1JNAyFSobAQ9lix9KxlPipgX7cehlMBxyDvmkhyhEo6Lz+T5V3Jzxj2ymSYwBG
	 aR927wiE6nVGt2nYegJ3yHu6OgH+qRmICnVKI08VZWkfzmJeQ7i/2yzZ3H+kWVAjnYzCh
	 lEnrSH5zpSKq5uaTMExjC5xcRZ7c2FnfN3i9Pa5fQIA9gmAUWS/EhgfyqivrMjy5/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kvillage-school.jp;
	spf=pass smtp.mailfrom=blh4s.28078.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=l0cOArn7;
	arc=none smtp.remote-ip=49.212.36.116
Received: from blh4s.28078.manager.combzmail.jp (blh4s.28078.manager.combzmail.jp [49.212.36.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAC3606A31A
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 01:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CAC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kvillage-school.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.28078.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=l0cOArn7
Received: by blh4s.28078.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jt0jV4ydwz1L; Mon, 21 Dec 2026 01:17:18 +0000 (UTC)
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
 q=dns/txt; s=tps-dkim; t=1797815033; x=1797843833;
 bh=36FTMHC+KEAGznuwAgVRlOEMl+TaXvq8TN4si/ld0yQ=;
 b=l0cOArn72MI+zY6z7NBcvxK1Ck84DsPC9frDqnE6UQ8nzWc5H3Ak711osfUCuzoiARfYvOlOe
 LEM8dtmBK20YN2snXUXDAZnZV7IU0yRHTIXHpWksy6RXkvj1R3CiS4YRzJ2qwG+dIOjVSF093rf
 9z++oalP8CNEmhObsCr4REXvLtwaffs5y918CeutdyEmquKP6s1wmhoLYa02sR92bDUhcpRDb8Y
 MMdQRymftx8HSgklpUuXdwW+15zvbEhEqPcwvyXY9jlajx1GVGy9c03HjRA6X8DDGD+MpOVzJzi
 itEP2gsDHslUKDtt/A8zKexqavUigT9TJ4ABKoHbOFig==
Content-Transfer-Encoding: base64
X-Listid: Publication-195f829ceb0b4a1f8c572cad2b9fd8c9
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
From: =?UTF-8?B?5qCq5byP5Lya56S+SyBWaWxsYWdl?= <info@kvillage-school.jp>
To: linux-rtc@vger.kernel.org
Subject: =?UTF-8?B?6Z+T5Zu96Kqe5pWZ5a6k44Gu44Kq44O844OK44O8?=
 =?UTF-8?B?5Yuf6ZuG?=
Message-ID: <3Tyd3QO3K0v6Zsk9kS3n5Z-1797814936112@kvillage-school.jp>
Date: Mon, 21 Dec 2026 01:02:16 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOOBiuS4luipseOBq+OBquOCiuOBvuOBmeOAggrjgIAK44CA5paw44Gf44Gq5LqL5qWt
5bGV6ZaL44KS44GK6ICD44GI44Gu57WM5Za26ICF5qeY44G4CgrjgIDjgIzluILloLTjga/mgKXm
iJDplbfDl+WwkeertuWQiMOX5LiK5aC05LyB5qWt44GM6YGL5Za244CNM+aLjeWtkOaPg+OBo+OB
nwogIOmfk+WbveiqnuaVmeWupOOBruODleODqeODs+ODgeODo+OCpOOCuuiqrOaYjuS8muOCkuOB
lOahiOWGheeUs+OBl+S4iuOBkuOBvuOBmeOAggoK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSBCuOAgOOCquODs+OD
qeOCpOODs+mWi+WCrArjgIDjgIDjgIAxMuaciDI35pel77yI5pel77yJMTQ6MDDvvZ4xNTowMAoK
44CA4peG44CA6Z+T5Zu96Kqe44OW44O844Og44KS5ZGz5pa544Gr44CB5YWI6KGM6ICF5Yip55uK
44Go5a6J5a6a5Y+O55uK44KSCuOAgArjgIDjgIDjgIDml6XmnKzmnIDlpKfntJrjga7pn5Plm73o
qp7jgrnjgq/jg7zjg6sK44CA44CA44CA4oCdSyBWaWxsYWdlIOmfk+WbveiqnuKAnQoKCuOAgOKA
u+OAgOOCquODvOODiuODvOanmOOBq+mfk+WbveiqnuOChOalreeVjOefpeitmOOBquOBqeOBr+S4
jeimgeOBpwrjgIDjgIDjgIDmnKrntYzpqJPjgYvjgonplovmpa3jgZnjgovjgZPjgajjgYzjgafj
gY3jgb7jgZnjgIIKCgrjgIDil4bjgIDjgrvjg5/jg4rjg7zjga7oppbogbTkuojntITjga/jgZPj
gaHjgokK44CA44CA44CAaHR0cHM6Ly9rLXZpbGxhZ2UtbGVzc29uLmpwL3NlbWluYXIvCgrilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIEK44CACuOAgOmfk+WbveiqnuOBruWtpue/kualreeVjOOBr+OAgUstUE9Q44O7
6Z+T5Zu944OJ44Op44Oe5Lq65rCX44Gu5b2x6Z+/44GnCuOAgOaApeaIkOmVt+OBl+OBpuOBhOOB
vuOBmeOAggoK44CA44Gd44Gu5Lit44Gn44KCSyBWaWxsYWdl6Z+T5Zu96Kqe44Gv44CBCuOAgOad
seiovOODl+ODqeOCpOODoOS4iuWgtOS8gealreOCsOODq+ODvOODl+OBruODluODqeODs+ODieWK
m+OBqOmbhuWuouWKm+OCkuiDjOaZr+OBq+OAgQoK44CA55Sf5b6S5pWwMTUsMDAw5Lq644O75pyI
6ZaT44Gu5ZWP5ZCI44Gb5pWwMSw1MDDku7bjgpLotoXjgYjjgosK44CA5pel5pys5pyA5aSn44Gu
6Z+T5Zu96Kqe5pWZ5a6k44Gn44GZ44CCCuOAgArjgIAyNOW5tDXmnIjjgb7jgafjgavplovmoKHj
gZfjgZ/jgIHnm7TllrbjgZnjgosxOeagoeiIjuOBp+OBr+m7kuWtl+WMluOCkumBlOaIkOOBl+OA
gQrjgIDlho3nj77mgKfjga7pq5jjgYTlronlrprjgZfjgZ/jg5Pjgrjjg43jgrnjg6Ljg4fjg6vj
ga7mp4vnr4njgavmiJDlip/jgZfjgb7jgZfjgZ/jgIIK44CACuOAgOOBneOBl+OBpuOAgeOBk+OB
ruOCv+OCpOODn+ODs+OCsOOBp+ODnuODvOOCseODg+ODiOOCt+OCp+OCouOCkuS4gOawl+OBq+aL
oeWkp+OBl+OBpgrjgIDnq7blkIjku5bnpL7jgpLlnKflgJLjgZnjgovntYzmuIjmgKfjgpLjgoLj
gaTkuovmpa3jgbjjgajmiJDplbfjgZXjgZvjgovjgbnjgY/jgIEKCuOAgOODleODqeODs+ODgeOD
o+OCpOOCuuWKoOebn+W6l+OCkuWLn+mbhuOBmeOCi+mBi+OBs+OBqOOBquOCiuOBvuOBl+OBn+OA
ggrjgIDpn5Plm73oqp7jgrPjg5/jg6Xjg4vjg4bjgqPjgpLjgZHjgpPlvJXjgZnjgovnp4HjgZ/j
gaHjgajjgIEK44CA5LqL5qWt44Gu5ouh5aSn44KS5YWx5Ym144GX44Gm44GE44GN44G+44Gb44KT
44GL77yfCuOAgArjgIDku4rjgZPjga7jgr/jgqTjg5/jg7PjgrDjgafjga7liqDnm5/jga/jgIEK
44CA5LuW44Gr44Gv44Gq44GE54m55Yil44Gq5oiQ6ZW35qmf5Lya44KS5b6X44KJ44KM44KL44OB
44Oj44Oz44K544Gn44GZ44CCCgrjgIDmlrDopo/kuovmpa3jgpLjgYrogIPjgYjjgafjgZfjgZ/j
gonjgZzjgbLjgIHjgZToppbogbTjgY/jgaDjgZXjgYTjgIIKCgrilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIEK5pys44Oh44O844Or44GM5LiN6KaB44Gu5pa544Gr44Gv5aSn5aSJ5aSx56S844GX
44G+44GX44Gf44CCCuS7iuW+jOOBlOahiOWGheOBjOS4jeimgeOBqumam+OBr+OAgeS4i+iomFVS
TOOBq+OBpuOCiOOCiuaJi+e2muOBjeOCkuaJv+OBo+OBpuOBhOOBvuOBmeOAggpodHRwczovL2st
dmlsbGFnZS1sZXNzb24uanAvbWFpbC8K4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSBCuagquW8
j+S8muekviBLIFZpbGxhZ2UK5p2x5Lqs6YO95paw5a6/5Yy66KW/5paw5a6/Mi00LTEg5paw5a6/
TlPjg5Pjg6s3RgrilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEKCg==

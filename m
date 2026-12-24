Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112152;
	b=YoZjGEUQ0oWFN1/q4Kimoi81FbCbLaKS2vmAQOB5PcwfJAsJbHVVHhg9xt8i679WoCWp
	 PmpJm7RNnB14vK/cLUHGh50ulTFkyLWD+Vknn4g+WAI+DEpjFbCZJhn1fjQqR4jChVbHs
	 oOnSstXT+Ok0TVz/OctdM7a6t56nIdv6Do3j8Q+k+Lccv+rMhMQuQ/iveRHZVbwZLPSw9
	 XmrCC0ayxmUYCtdHW3w0aTW1vc6aUBZJBL+z5HeTVBfdN2zQ5xHfHz5JJkYz74FloPPxi
	 pf5AweXa2n3+H7vVEll+7E7B/3h7DFLOgwzntWFFsKn2kD1NiLhiKMk5++TJ68KtfEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112152;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 DKIM-Signature;
	bh=w83ksVZ/aXnv1w4/kBsKjTO7yHGAty/f9ze6+PbUQRA=;
	b=sRgi7qbiG7J0vQDmybmN+JNYo3gXchUBNHUj0/Kelrrk6qCYGx0pPr/WosHMq4gEpqTb
	 Wv1oaU4a0HRSQOeayekwKYUHCfzwk2wDTEBLfOMODgaaG8j/f7kbBaZK9vHmgvOVUu6z7
	 zshOUkWHikyfgHAmNwoRWF//6hoDPdmyfJat5/4/6/Uv4u4QJFjQeLEV9DAtBQjuTNt73
	 i0GKckDeQsMPImMNA/zp61x1FSR8apuCsCd2aFW45w61qCtdZaDdCxO+cPka81dhhc0ge
	 4dG3U1fgT+aPPBQtTz1KgXxsPHvhFInG76axdQ3cuAfp/3PwGk1S4v8aOv6ZqimiCQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=CQ+l9q94;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 8748C606A31F;
	Thu, 24 Dec 2026 11:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8748C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=CQ+l9q94
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.3.11
From: "Li,Rongqing" <lirongqing@baidu.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	"linux-rtc@vger.kernel.org" <linux-rtc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: =?gb2312?B?tPC4tDogW1BBVENIXSBydGM6IGludGVyZmFjZTogc2tpcCB0aGUgUlRDIHJl?=
 =?gb2312?B?YWQgaW4gcnRjX3RpbWVyX2RvX3dvcmsoKSBvbiBhbiBlbXB0eSBxdWV1ZQ==?=
Thread-Topic: [PATCH] rtc: interface: skip the RTC read in rtc_timer_do_work()
 on an empty queue
Thread-Index: AQHdbPiRphbXY2TorUaS2iV2QR4S6LdsW8lA
Date: Thu, 24 Dec 2026 11:35:44 +0000
Message-ID: <81502268571843f8826448618396fd20@baidu.com>
References: <20261105073742.2193-1-lirongqing@baidu.com>
In-Reply-To: <20261105073742.2193-1-lirongqing@baidu.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798112147;
	bh=w83ksVZ/aXnv1w4/kBsKjTO7yHGAty/f9ze6+PbUQRA=;
	h=From:To:Subject:Date:Message-ID:Content-Type;
	b=CQ+l9q94uA4jxp/Jc6GKtfFx+jdJLE6DbB/UmNPzKhi03AueYHJwljQTCPRFpC1v1
	 1NcC/CfcipwMo/jlm8kLyZ/W+AGI2zYew4rXpZBZcPGjaUe0xiqBMJvyCs52w8yAn4
	 Z+qJrtdnei+UbDvn06DwMqOoAtrJo/omkvS+bfNcZfDB72gHjXn30zm8CycsC0wnUj
	 ZdUD8eYy2HZFZHdBcALY+Ee+2D/2I1e1gGlcWzOFOfrWWwte9X+mVwyzHB+89S6/DL
	 MYe7AIJwfVwrU7E5UhOQllXK06vnEnRz69pHJ8wT2BmVExwCJ4031hVwQRH7LxX1x2
	 q29bsc79kH6rA==

DQo+IA0KPiBGcm9tOiBMaSBSb25nUWluZyA8bGlyb25ncWluZ0BiYWlkdS5jb20+DQo+IA0KPiBB
ZnRlciBydGNfc2V0X3RpbWUoKSwgdGhlIFJUQyBjb3JlIHNjaGVkdWxlcyBydGMtPmlycXdvcmsg
dG8gcmUtcmVhZCB0aGUgY2xvY2sNCj4gYW5kIHJlcHJvY2VzcyB0aGUgdGltZXIgcXVldWUuDQo+
IA0KPiBXaGVuIHRoZSB0aW1lciBxdWV1ZSBpcyBlbXB0eSwgdGhlcmUgaXMgbm8gdGltZXIgdG8g
ZXhwaXJlIGFuZCBubyBuZXh0IGFsYXJtDQo+IHRvIHByb2dyYW0sIHNvIHJlYWRpbmcgdGhlIFJU
QyBpcyB1bm5lY2Vzc2FyeS4gSG93ZXZlciwgYW4gUlRDIHJlYWQgY2FuIHRha2UNCj4gdXAgdG8g
M21zIG9uIHNvbWUgc3lzdGVtcywgYmxvY2tpbmcgdGhlIENQVSBmb3IgYSBzaWduaWZpY2FudCBh
bW91bnQgb2YNCj4gdGltZS4gRXZlbiBvbiBmYXN0ZXIgc3lzdGVtcywgaXQgY2FuIHN0aWxsIHRh
a2UgYXJvdW5kIDUwdXMuDQo+IA0KPiBDaGVjayB3aGV0aGVyIHRoZSB0aW1lciBxdWV1ZSBpcyBl
bXB0eSB1bmRlciBvcHNfbG9jayBiZWZvcmUgcmVhZGluZyB0aGUNCj4gUlRDLiBJZiBpdCBpcyBl
bXB0eSwgcmVsZWFzZSB0aGUgbG9jayBhbmQgcmV0dXJuIGltbWVkaWF0ZWx5Lg0KPiANCg0KUGlu
ZywgdGhhbmtzDQoNCltMaSxSb25ncWluZ10gDQoNCg0KPiBTaWduZWQtb2ZmLWJ5OiBMaSBSb25n
UWluZyA8bGlyb25ncWluZ0BiYWlkdS5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9ydGMvaW50ZXJm
YWNlLmMgfCA1ICsrKysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspDQo+IA0K
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ydGMvaW50ZXJmYWNlLmMgYi9kcml2ZXJzL3J0Yy9pbnRl
cmZhY2UuYyBpbmRleA0KPiA5NjYyNmY4Li5hNjViNTk0IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJz
L3J0Yy9pbnRlcmZhY2UuYw0KPiArKysgYi9kcml2ZXJzL3J0Yy9pbnRlcmZhY2UuYw0KPiBAQCAt
OTc3LDYgKzk3NywxMSBAQCB2b2lkIHJ0Y190aW1lcl9kb193b3JrKHN0cnVjdCB3b3JrX3N0cnVj
dCAqd29yaykNCj4gIAkJY29udGFpbmVyX29mKHdvcmssIHN0cnVjdCBydGNfZGV2aWNlLCBpcnF3
b3JrKTsNCj4gDQo+ICAJbXV0ZXhfbG9jaygmcnRjLT5vcHNfbG9jayk7DQo+ICsJaWYgKCF0aW1l
cnF1ZXVlX2dldG5leHQoJnJ0Yy0+dGltZXJxdWV1ZSkpIHsNCj4gKwkJcG1fcmVsYXgocnRjLT5k
ZXYucGFyZW50KTsNCj4gKwkJbXV0ZXhfdW5sb2NrKCZydGMtPm9wc19sb2NrKTsNCj4gKwkJcmV0
dXJuOw0KPiArCX0NCj4gIGFnYWluOg0KPiAgCWVyciA9IF9fcnRjX3JlYWRfdGltZShydGMsICZ0
bSk7DQo+ICAJaWYgKGVycikgew0KPiAtLQ0KPiAyLjkuNA0KDQo=

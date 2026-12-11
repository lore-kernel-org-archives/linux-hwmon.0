Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029003;
	b=PksLOGBo8Cdxeo6aRUnq1v++aasUF65Dy0IifE4TqJ+AHV0wghsGL1x6ukabQwthkVny
	 uzcpcZZp1qw5mNOWrUVXQ7uAk5M/9+ViEdsZliChRFN/4Oiq5L5jQ+meV3khDgLyTmIUb
	 liT9QCMAsRudBh2JvnfuuRWWohha6ciNqyoA/746Y1UgrHoUw/2L3agEvIqAVNARblons
	 Gx/4QlG4hs6fDd9PDMLLJqQUmZIj8iv5mjrR+tfKEIVOH44t2sdkbiGbZ3EWgnKWVuZX0
	 88JoTQA7yS7SS0KNPAVP66ZH/QNEQZhTtGkZqtp+WzNe26GkbC9toHPGWkiASIgNYHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029003;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=6za1QKW40tR/8b28ppOoU4GPcKWEumSGKpTe0kXJRc4=;
	b=EFxCkLmkAOXnKFQPqTf2a7NHsXCDVlssAZ3xaT57iUf0bHwPZ4sBO+QVXGI/80UMwFsh
	 wBtjlgiAZ9uBykMaPBzw+YkGncw2dQCrpjtOdZaRwRO7uY++zNGvcOjku5DSsVnAYJvcC
	 a5TpEyV9jSp8wSU0eHAtKvNoaZPrhDktfraagrEPyye9rrOjuNSyMltPijLFZCqM/yNhU
	 5gnjHjxSq2czIoqwcv4Og6AidsN5PDGmCADrqaJvsV+rq1P9ElTTU9HNQd9ST1na/PwSu
	 1DWzkD3A9yajdZDO7C2/S34iplqsmH8cKy85j850O8svq6IIY2e14VlTemu6NYb/8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=OFNONEng;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C379606A31A;
	Fri, 11 Dec 2026 22:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C379606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=OFNONEng
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id D6AC1FC22D;
	Fri, 11 Dec 2026 22:43:20 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q9UqAFNML1uM; Fri, 11 Dec 2026 22:43:18 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net B70DBFC304
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797028998;
	bh=6za1QKW40tR/8b28ppOoU4GPcKWEumSGKpTe0kXJRc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OFNONEngVoDHlSmRdzOkvVijehSTXJV+DV6nYoArE2W8EkADadwC2SlTB/wNLKXpp
	 DHh5QZaNvia5BmjmLHUFfDYUkN4i6fF4IBlKH+Thd7mwWHsdljd8ip+xuMPF9MOk4t
	 XVjChrW5cyuBSdUrIPMEoRPGp1W4UOMH0OkZyygbOAZ1qxb2gP1tn4kS5811zc8H2k
	 DA8cz/igiiDsLk3/ArmQk5BXZba3cSl7n///1Usf5IQOEhagvSen0xnPBL7nVYotxm
	 eIw5220AZ0mpXIfUiCWZY2QbtItyADDZuXxOOtfixGAZyIUu4n8n3j3rvdae09WB8y
	 4s7Croi9WOFdw==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v3 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Sat, 12 Dec 2026 01:34:03 +0300
Message-ID: <20261211223404.113450-4-mfthesun@vivaldi.net>
In-Reply-To: <20261211223404.113450-1-mfthesun@vivaldi.net>
References: <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211223404.113450-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

On the HONOR MagicBook Pro 16 (2024, DRA-XX) pressing Fn+R emits
HWMI event 0x2a7 to toggle the display refresh rate.

Map 0x2a7 to KEY_REFRESH_RATE_TOGGLE so userspace can switch
panel refresh rates.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 8a5826628..79849c03d 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -101,6 +101,7 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
 	/* Keyboard backlight mode changed by the EC (Fn+Space) */
 	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0


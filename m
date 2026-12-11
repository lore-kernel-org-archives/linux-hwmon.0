Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020268;
	b=bd2EOt0ayiL5sJFJCBEO8yV//uIlqK7cmcBz+Wl9GMa04MmkqrEeGlqEr+jbvECYrRgr
	 Cb5tq9KFM9SyO5EMGcTykBIoqYK6Zw13zpFQo5FCh3r0Lj46MPRU9MqPClNsSWss01vlW
	 uMi3IMnAbNqOBPB3p+08pBisxAXbJWa66xbApVrXj0RxmEG58EEAkXr8TgkAGGp/WOEc+
	 XWx7fLyIXmP4LOL4PdvJGEXBwfqahjjTPpV7IwAN+9fm8zq9r46XQH5eo+dx2L85ME2QB
	 jSRoUEGXvRmJGbDNQlCM714aEFeKct6paFHwTKbQHFth40MeU82GVe8DIvxfhpxP0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020268;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	b=FOe78EgJdlAnj5Pv2ZnN1Q6Np793TcVA+Kx1E1b6p426pUq+K0HaOJNHbMSVLvRQcTQ3
	 lXLnAJzU3uz7bSuaLK3dZAH7zAzBUNNzmBxeI2ZlzC8mxXTKyvUqhDmKbb2w0f2PKHs8T
	 D3Xaeu0wm+Rxi4LnZ6u4FxIAjpwXYz/dxEdWTrMEPuU1ojVkvYtWBc8QhZo/Qsc9Q6ewH
	 xQNvFaBtLTbKDV7MZsOLUm0Tx+tL38FFptnnuuOGB1pG6w5cUcQpEuNsXRwjpuLGuzE+B
	 0Tf6N8oehCq2Yc6RroE7BD4W5U7CrQhXV2t6OmfXbGMAe1Y8IW1JYrISPV3XWoRbmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=HXvYlci7;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC78606A31A;
	Fri, 11 Dec 2026 20:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=HXvYlci7
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id A97F5FC312;
	Fri, 11 Dec 2026 20:17:45 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9gPrHcIfUgqC; Fri, 11 Dec 2026 20:17:43 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 87FDAFC288
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797020263;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HXvYlci7Ls9JgDM1BwHbtNCQQn9ONzf9dpp3SYRIQEmfkOOnP7PvYNY/oOLW71TXn
	 zkPvqPFvSc5V24AiBr+0AL3k8rcJdWXDK6aZt2cMuo4WRZBEjL9bVZVmHi9tYrfg/6
	 17E8DHRgRT0uLcpeL7v0XFjvuUCAxx4U8ZKl5UJfVkdo+UwwHhMLXDBLRNe+ap8lg+
	 rXuYfeBxih/3UiRwnhE8cs0MA/pXQxWpJ+lzn7L6Zahwa1PCDompdgxg2ysYqpoedm
	 ppkC0LPySuW01xr/vbGi+YQFoXTLx/ILpRUXmwTzCxR6FR+vY/TxLM3ICZl0aOwA9q
	 akzLr1p1pEV/Q==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v2 1/5] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Fri, 11 Dec 2026 23:14:31 +0300
Message-ID: <20261211201436.79072-2-mfthesun@vivaldi.net>
In-Reply-To: <20261211201436.79072-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261211201436.79072-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

On the HONOR MagicBook Pro 16 (2024, DRA-XX) the touchpad key (F3)
is handled by the embedded controller: it enables or disables the
touchpad itself and then reports the new state through the HWMI
event GUID as 0x2a3 (touchpad off) or 0x283 (touchpad on).

Map them to KEY_TOUCHPAD_ON and KEY_TOUCHPAD_OFF so userspace can
reflect the touchpad state (e.g. desktop OSD).

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c..6671bdca1 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -75,6 +75,7 @@ static struct huawei_wmi *huawei_wmi;
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY,    0x282, { KEY_BRIGHTNESSUP } },
+	{ KE_KEY,    0x283, { KEY_TOUCHPAD_ON } },
 	{ KE_KEY,    0x284, { KEY_MUTE } },
 	{ KE_KEY,    0x285, { KEY_VOLUMEDOWN } },
 	{ KE_KEY,    0x286, { KEY_VOLUMEUP } },
@@ -91,6 +92,8 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x293, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x294, { KEY_KBDILLUMUP } },
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
+	/* Touchpad disabled by the EC, see 0x283 */
+	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
 	// Ignore Ambient Light Sensoring
 	{ KE_KEY,    0x2c1, { KEY_RESERVED } },
 	{ KE_END,	 0 }
-- 
2.53.0


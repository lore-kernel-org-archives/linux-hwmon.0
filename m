Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020632;
	b=Ql4G5i0Zcq6l6Tdkky1rsS4k2fdZeeH9+jss99HCMu4gzVI/JymRiMbV8/NKcORJdL4h
	 NuG3hTEpYNe76raVMrwMlhwYC36fQDYf78NpJ1vjHvoxi/H9TvqaocbZ7NM8Wa11zNOIQ
	 hvQej8XDUIQyfyYV2Nbt7dmjVNdyDmJ+Ly4Zk2NyPE6rt6+WHjq5CCrZf9XhFrVd7tcD0
	 M9m3QbhO2hVrn0VOzWfv/R4q4NPohBHHxhH+6DuFNmg94Bj0h5OM7qyUau6BV2vXw69K0
	 qTcu8tgi3T3MlW1v9zlNSPyhp5bkxl4pBaIEe0HvoV0wnylLPcGp+hjEtVebrlSAvvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020632;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=6VV5O64TqW4/xKpIBIAf/tPnOAAomTF9RDVSOmDQHgs=;
	b=Nh8aXx4KZ6KTKyV95Fol69m/6dj/Jo6J1lFB8OHgIE0gyd+b2dJyTLjOWhOi6wOO4cb2
	 1R0aaRq3hd9z7NkvjfVKA8ljdrTh7UrNyGhaHTOuP0FcHWM3eBPdand/HgMiusLwZL9DR
	 J2EhAgQfkQPZyW9drs/2gUMCbG5l5yAOliVpoiH+Jeo/4WKbJtSvswB9mWe4xZ9a4dCWi
	 U72DwzLO/Bn17IJR5ZTiRlTMJGcqAn4/Vzq5coa/QYZJqCqBtzTpwAJah32H2gyg15BDf
	 w2Or0b9Wv436WW5u6uJ7c9j9Zob5cClOBXDxa+5Bv3w6ZL+GqjiCJ52pD9D6S3a8vVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=kjNPpe4i;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB572606A31D;
	Fri, 11 Dec 2026 20:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB572606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=kjNPpe4i
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 15980FCC27;
	Fri, 11 Dec 2026 20:23:50 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FlX2kpcl7kBi; Fri, 11 Dec 2026 20:23:48 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 2D48EFC29B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797020627;
	bh=6VV5O64TqW4/xKpIBIAf/tPnOAAomTF9RDVSOmDQHgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kjNPpe4ie28LomefpWpH+IunhkZynYm04fYKGQMTs2Ud8OBjw9pGWc6TMvYLmHYui
	 adhvp9FQMST0iiWHmfkShTUIwZWos4gciAgmMHuKNIwEs2hJgQbR1U+LJpSh0Nnq5e
	 2icMtSCP7/KM07LFBmGxEWLmR1yLA/towQ8DtSUNNfSQ0x6tdd3jkwesokG3XL49xq
	 C+uCtVq+RUkdjhn+VHuvZdh0Oou98W+OXtnQXHP2IFgEf9Swu112ydeYi0bMl6S+Wf
	 VTuTECSHf1NA8EF94nrvnm8GHMG551vRc7WSl8nDtePV+OlfD6JuaFzjPmB9L43NJ4
	 Q53vzvsBzEw+w==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v2 3/5] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Fri, 11 Dec 2026 23:14:33 +0300
Message-ID: <20261211201436.79072-4-mfthesun@vivaldi.net>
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
index 809f03a98..fd96f5b06 100644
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


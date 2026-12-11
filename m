Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020091;
	b=rZKamCMbJhOCohGNhayaQWoAD0yN0czuunMA9IlMCfGnBLre89MTiARIinAXRrHxyANp
	 alXiXFs/0X15gBRn50Xo9vSzq+6jFVY5ZYp6EnHBxF57aTVonM7NYu442htiMikpmm1T6
	 b/Y6fYhPjel/GC8K9sWOY+ieRBY6LJmckXAm0KZEH4oiBS3jVQ6bAO3vsNaFQ/bl8BM3R
	 sSVfq0zwsHSu0rqBbxK3E6SwgPdSMeYgO67Wk4n7yjKlkAxu2rXqz2qOtw4WDrtbzm8Mp
	 kvBWiTSX6k/8rkbjhpVeyqFr1V3WQRRTgbdHtSv1TMuZI4IC34K1RDXhm8ICuFr1EwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020091;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=bovaqbYN42hbgcBh8/PAzuMr+LKb1atEWz7Ax28gAPo=;
	b=v42G79j7YdXcVz28zPgOP8Ktr37GBQp2FubHceaYQHBfL9LiytzKcpSliznHTzrAZp/T
	 QK2rr6OpBZVb3fxoBbkqzsbGV23GFoHOuzv2pPzDm9z7rqr/6fkh1ouZYKToPjD59z0QT
	 6LO44N0OH32zfBg2QV1Za0/MPrXw5EjME7D8b+8QBDGMV7dj4Plno6UxH56kRK9RvbZ6m
	 iNY19UbRxLZuwLAqRgKYoZG81ndgiTbV8lFAqQRyjobtR6S0XLmFL9/A/bqHfp25XVoRw
	 tMkakxOcALcq6D1ylkq29obxnkWsIwv1wZBU4L6LSL2bG1cs6q4gmbvZjXN+Pxlkv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=T03ZA0QH;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E67606A31A;
	Fri, 11 Dec 2026 20:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=T03ZA0QH
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id E8CAAFC312;
	Fri, 11 Dec 2026 20:14:41 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8wcuO5ckmBsO; Fri, 11 Dec 2026 20:14:39 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 14FECFC122
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797020079;
	bh=bovaqbYN42hbgcBh8/PAzuMr+LKb1atEWz7Ax28gAPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=T03ZA0QHT8fi5Vqp40pUtPviQrEdFMCxCY8FP//40epxbfQiY5PTir4HxLxzLONep
	 iY/2vmxbGo/d4Ik1Q4pUIVumOgNl84Cerqed4XpmtX9eVjhGpp9Io6gsAyQGXdI+Q5
	 n1U/rOqnSkcWLezVJHNIzhGB3HxfeEqYwQF05x9inCgBlF4ol+o0rs7rUZgdlVolel
	 53SkkPy6WRuYrln3PInRfuABMEpnGh+vP4uSeOvw2DVD5jcbxgkxT49zD/Td89rFHE
	 9tPXFbwP8NNnc4pcYPPLhn1P89ULiaNNgDgdhMKsxd+AHlNzHq2fN0kxDYjA9iXyGo
	 GiarHlO7MnrVg==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v2 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Fri, 11 Dec 2026 23:14:30 +0300
Message-ID: <20261211201436.79072-1-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

This series adds support for the HONOR MagicBook Pro 16 (2024, DRA-XX)
WMI/ACPI features in huawei-wmi:

1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
   and KEY_TOUCHPAD_OFF.
2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
   with hardware-change notifications (0x2b1-0x2b4), suspend/resume
   handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
   ABI documentation.
3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
4. Expose read-only hwmon fan speed sensors (fan1_input, fan2_input)
   via \GFNS (0x0802).
5. Register platform_profile ("huawei-wmi") via \STUB (0x0E04 / 0x0F04)
   and handle Fn+P EC events (0x2a0 / 0x2a1) via platform_profile_notify().

Changes in v2:
- Initialize device subsystems before installing WMI notify handlers,
  unwind handlers on probe errors, and clear kbd/pp state on remove.
- Protect keyboard LED brightness updates with led_access and preserve
  the raw EC mode, including AUTO, across suspend/resume.
- Make stop_timeout compatible with the Dell ABI: decimal input with
  s/m/h/d suffixes, strict range/syntax checks, and seconds+s output.
- Restrict fan sensor probing to DRA-XX, probe both channels, and expose
  only working sensors through fan_mask.
- Reuse huawei_wmi_pp_get() when probing platform_profile support.

The v1 series was tested on HONOR MagicBook Pro 16 (2024, DRA-XX).
The v2 series has been compile-tested against pdx86/for-next.

Denis Yakovlev (5):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  platform/x86: huawei-wmi: add hwmon fan speed sensors
  platform/x86: huawei-wmi: add platform_profile support

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/platform/x86/Kconfig                  |   2 +
 drivers/platform/x86/huawei-wmi.c             | 528 +++++++++++++++++-
 3 files changed, 534 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0


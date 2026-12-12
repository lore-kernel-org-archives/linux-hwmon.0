Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062429;
	b=3hyT9vjeMBMynDrU8GFOthVZ32db4MgoBSweYktHQzBqEpEWVGulTwZmWck3UH6gTw0m
	 nnFOrYkPfWGi2uraOo1jWH9hmraBEXVOSmj//rZ6MJTjRzTlsVka4bRTJ7Xdprto9+ixe
	 YZaKCqw7+0ofSb94+ZVCL1xy1Nz1HkeZGn30ZFKElnZiu8hec61l4iPcoOoi0rrr1FL/8
	 UR9yZCl5aW8nf7EBOl3k8Em9R5xmOtyTf2Q6AWeeluaoSDUNOS7Y54N/cjOvVyr6Ktpkq
	 hBASXEtDDFFaWO18kbZtk3YP5oQwFrn/a1ChKXVwHpkB1tqGJ4LGhELBbiAlGTm+RIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062429;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=J9TUkbtuA0EMyOII+XAIaHkdgv3hmGOAPS4RImJdCpQ=;
	b=vym/HAqkmMV50epFlcaEkg36KTmcE7aVo99lJHaoqbdIcipfOulvMbQbLxCNkT5Kd2dM
	 K7nM9u5ThRJx4YDX5MlMdvhAs1JKb0JCHUv1H6Sli49dn3W34SKdAmQrJ0JuZ6yEuATCP
	 tzpWKG0X3solzd5mDn4V9n4jtMwM41ZdRxpIXzmaH4xiwCFIL9HfmJax4Sh/gbV21+TsC
	 a4se1CzV7mI7SeBWo1rYik7TupaK2C1pyLGBE/GTAS4FPRnuKw1WaokFM7ndnx2++cYHX
	 RsmmDfi6AP2MCrjhgFkqAeBsUIrNk7GL35YAgmurp4AAv/Lqf54UVVDquXB4ICHAgbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=qoiAqkAf;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B905C606A31A;
	Sat, 12 Dec 2026 08:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B905C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=qoiAqkAf
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 11F8CFC314;
	Sat, 12 Dec 2026 08:00:26 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hcnrWYDQ6Bl0; Sat, 12 Dec 2026 08:00:23 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net DBD97FC324
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797062423;
	bh=J9TUkbtuA0EMyOII+XAIaHkdgv3hmGOAPS4RImJdCpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qoiAqkAfSFshSEGI1BLw5mruz3ejfwaGjrbfWa5dgLvemTD7dR1hgFdkiAf1OGV+n
	 VLPup2o4lqh5GFH86R+h9K5gBbgZ6EUPAJSa8ntC20kJBNUTAC7V7myT7hh5Y8su7o
	 8FaBzuIXPg9YxFABLUSn3q37mIjdelMkgRfR/eOGxbY+43GE1IEbSrnxAYTxs3qqSH
	 /nmv1fFRPFCr2k8iiuW79fQN2FOzL18jTME2afTHKnCy25HeuCk0+dUiPqBaxFosjp
	 69hS3bfnKdtt1ZpXRHRaWaLYqeGQT/vrNbr76hrltjIWzHVITL4gSIJUscjMiyuR0f
	 vmCw0JS9UpWzA==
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
Subject: [PATCH v4 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 11:00:17 +0300
Message-ID: <20261212080021.182584-1-mfthesun@vivaldi.net>
In-Reply-To: <20261211223404.113450-1-mfthesun@vivaldi.net>
References: <20261211223404.113450-1-mfthesun@vivaldi.net>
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
WMI/ACPI features in huawei-wmi and honor-fmi:

1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
   and KEY_TOUCHPAD_OFF.
2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
   with hardware-change notifications (0x2b1-0x2b4), suspend/resume
   handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
   ABI documentation.
3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
4. Add DRA-XX to the existing drivers/hwmon/honor-fmi.c driver, using
   the direct ACPI \GFNS interface shared with FMI-XX.

Changes in v4:
- Use a driver-owned kbd_lock and kbd_suspended flag instead of touching
  LED core suspend internals. Deferred brightness updates are flushed
  after resume so they are reconciled with the restored raw EC mode.
- Place GFNS fan support in the existing drivers/hwmon/honor-fmi.c and
  preserve the honor_fmi chip name, avoiding a competing hwmon ABI.

The platform_profile patch remains separate from this series in favor of
Fuwei Xie's v5 implementation, which has been tested on DRA-XX.

The v1 and v2 series were tested on HONOR MagicBook Pro 16 (2024, DRA-XX).
The v4 series has been compile-tested against pdx86/for-next.

Denis Yakovlev (4):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  hwmon: honor-fmi: add DRA-XX fan support

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/hwmon/Kconfig                         |   4 +-
 drivers/hwmon/honor-fmi.c                     |  10 +-
 drivers/platform/x86/huawei-wmi.c             | 344 +++++++++++++++++-
 4 files changed, 358 insertions(+), 12 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928369;
	b=PP+qTUtCUIlh4dCxtAvQMrx4+C922wnkIva1VX/wAwfMJpXI3CDvB1UNzLnufYX6bzK1
	 x4/K7+zYnzXl3KFeg9tulcXpojXBLbslUjMfI6ZFiVB/n7SF8Qeqb3J4hEGx/aqvhhRTU
	 kkTbrem289RBHCH1vTvRB+OWqPu9vSE7EeNAEB4RsAs7UzmYcs9NNVrp8flvVL+Sfmk4r
	 25Gb5Duvj32Wp11gkEmQEGzhTeNeAfFb8Ou9wBJC5U6VShyQ6nGJOEtQe8rnJdLJiqWhN
	 SKjW9roW+cJhOjI5YoTJb6vVHhY9eK26CR4BVwYSsUxvFeGySNnMPRASOg+fZwOtvhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928369;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Transfer-Encoding;
	bh=k08mweGlKNrUWbciNX/KZPAmysM695xN2NeNlxaFSv8=;
	b=GheK9LVfWDoKejPvAfEuEvlWErHfK1yViVutlplUUHBIaQWwIcBTyQ8ScuvYp8yrnocc
	 raAwIHXAUCZ7s4ld01u9jn1Mq7QfrmRfsddjONTfLLB+XXgWiqPuDP7j51NHJ1KIfhBwl
	 G1V1+kZN/hSLjVd9IA8xierUTxAjUfEce0EisJz4+lQ3xtv1jDEzIZScYDDxE+1yQC4Wp
	 inbDSIdNnMrMSUZ4rB3WoDgz4yagRleaNE5Yv1nUwUPYOefMAa0lMpq0cUE47Aofs9aLe
	 /mJBzLAhpCl5BWrxQSNKXHbGGfH3+ergqZ8rnNh+FQh3HEhauadHn2yofnJqV0t/ucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=WvCgUdJV;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF1C606A68C;
	Thu, 10 Dec 2026 18:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF1C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=WvCgUdJV
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id BCE49FC439;
	Thu, 10 Dec 2026 18:46:00 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LhcWCJ6-wenu; Thu, 10 Dec 2026 18:45:58 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net BF37CFCE34
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1796928358;
	bh=k08mweGlKNrUWbciNX/KZPAmysM695xN2NeNlxaFSv8=;
	h=From:To:Cc:Subject:Date:From;
	b=WvCgUdJVixdjVPhLDfYiV7RAZBjQn6nU5dIPU5mtFHvwYSWay4wCN7hOhXORreK+M
	 Ahef90lFq3NnToMcQmsJveW5hEBLzSlDQd5B302NCtEvWaFXVNJtQt3tySWH8Cd0CJ
	 geN1TZZpXCULY92CPpHhDCzKtZZprKWzTofRG26y3XRKG2nKRyc5N0lF8C8qogyl++
	 Haph+nRr24i43BZZqam1+lkok5AWGnKcbb5REMutrs2HS8R4KhtyzWzilxFp8n0cbf
	 0Q3z0Ls2gcxmEIGUtURx+U/HTphpgaM01XuWuDkrn73z1LlwX6AyP1uZbF3IYDfSIv
	 qRaQoEAa4JjDA==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Thu, 10 Dec 2026 21:45:44 +0300
Message-ID: <20261210184549.20798-1-mfthesun@vivaldi.net>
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

All patches were tested on HONOR MagicBook Pro 16 (2024, DRA-XX) and
compile-tested against pdx86/for-next.

Denis Yakovlev (5):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  platform/x86: huawei-wmi: add hwmon fan speed sensors
  platform/x86: huawei-wmi: add platform_profile support

 .../testing/sysfs-class-led-driver-huawei-wmi |   8 +
 drivers/platform/x86/Kconfig                  |   2 +
 drivers/platform/x86/huawei-wmi.c             | 386 ++++++++++++++++++
 3 files changed, 396 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0


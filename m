Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963084;
	b=Mb0PLG2OmPs3fWWdlPAzdyEIS5Y+LH4h5PR2y94tJ1LQOvWb/kUheIi5wffP2ZNtFSMN
	 BvobCnjBr9Ic3L0tsOiQAmTyEcH55R1lWSvuKnbnW1x5TzoAZRNR0IPBWODgmMueI72W3
	 YM7qnRO41w+juhopoRfAaUYN2h15039cKOMMBnHD2CsjgyUw3gt11UaVZHD+lv5y/iV6D
	 ZNsdyEXH0JLQtNI5Kcsg5mE4gLRTnaNzlw89LTcqI70JZyUII+okbBGWWvUHr8d/sBmR4
	 1ixeHGp1bJDaSEaCNsKbdpOmCUZGyCynJ01sTVrEcRTWmS4mivSEg3/tF7jyJJnGC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yzk7ZeViu87nn8F2KbFRmEoRbSSg9Fz01RQ+HBVdsTg=;
	b=UiMcdFdIMNGmLTgyTzk9SOH92A6OUfrpWthJDbNhG826cQ60pQuNzNWsnDbbsAj+i/30
	 JHI+VxfzAigmvkDjY9ou/PVZ4VYRmrSyjOgkc8CuA/w8Jzr+n39RmHVwKXiKrP+LOH7TU
	 MthHNGbkX28mKAf3kibrtj65YhKPlzGt6+S2Yo/AQwQX3rEkXF+Tf1iwv45A6A4V2BIyX
	 3aU+E1LSOY/duBB5yY8q3AKLxDDn0ytELbLLDq/MQlEJYAPmBXKAu1KwiD5qOIPsXa+f0
	 r9KUuxwNXnGeY8fZVSQ/k1fVWcoNv/O0jXgbSxTBa2AXzktN20mwDBC/pMjuA4bVmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBmHMWxO;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E78606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 04:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBmHMWxO
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso580713c88.1
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 20:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796963083; x=1797567883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzk7ZeViu87nn8F2KbFRmEoRbSSg9Fz01RQ+HBVdsTg=;
        b=ZBmHMWxObxuyEirKU8PGGK/sj9jlu/oZYOOh5NYLPVKFajfwt+I2BfR7ZJ4aguzkC/
         mQw+4/D0tuiBlaizExoMVPtCysXX+cQrnX3HTdE8DJmrfhDjcJ7j5StogB7gCUF3hgKo
         a1ao+3fWKlQdhxscLZgsZTN63zgV37C8pAEjv5GRBc1/ySDF11wKnzKQiVl5Xc+man5c
         9Vq3UCb5GF2CKaI2kzUsitNiZNPv0eQoOSmktChy5koczEInGwsC/GLkZeUJUtLknJnM
         Cj8cjLyIvG9INfBMRuWfh0WztqvCnYL5OzyME10krw1iv/yCS25gdUb9AdxlZv6PpbDZ
         qMwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963083; x=1797567883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzk7ZeViu87nn8F2KbFRmEoRbSSg9Fz01RQ+HBVdsTg=;
        b=HaiUkZgq2YRHriiS5lhIMPuuX3NIxPvKleK9YTmVg8NfYbDzmru62LkWhr5bQvTzCx
         nD7j373WxRYWucS5RZKYSuSQvhAMfvvDd61CPiBVBC2EJOagWSSKr5K+ldhA2JhsvC2a
         PmxORKtHpEdE4fujOYYfcr14EyV2oJh5wHOEx5O+6djhNLYO0jIlsJfWOIDIT25miEvM
         PhmrT57r86pur4LceA++gQjA2nF78eE110vwPv0j6hMivgp1VuPQW5sFuD5QMnMBWCEf
         YEe1a2fD4R6Ug3PCXjZYqsa/fV2N1GioxB/588nbCMXhu9vIEIM9R29jvTs7lU0uG7a0
         RAFA==
X-Gm-Message-State: APuU4Z+IUTOU3dWqcoetzDAZBxTw612HF5Rrd60+PnQnt/BwQ/QJevoH
	KTpsnmWCMxCgYSxcGeOOeAvY3C3uFft9F9LYWqnu987Xq+s8WhIAeAHg
X-Gm-Gg: AZFdTZcc7NGXFdBUHxE8um5ZziXV4D9bh3Chr+jpZN32sN4pVFGnQmAtfeMn/3DxmxQ
	wuk7d8SMCdrNvhR2pyCcDlXRWz7IvmP2DXbUYyZtGv3vQ0zNZ2di0HwsgQkLMYPRQofUVE6IHUq
	SieqNfGtd1wNO0rtKxqfCCisuWvyhN1ub2GrZCpm5P7pV5FzKNlXNMR4BjbqumxQBIo2zeEs8LW
	ByWj7FgyU7ssInre3mXK5YIli4eUVo5MdJqOYZJ1bpbJfAxTEIq83fUUBnZvtQ8Gkq6epNuJuid
	4GoeJv3B0z4othcgxdf0B6eJ2uKRhkteIN20N2+cxShNGtz0DEBWo9SllwSmoU9b8TjXK3XKmHw
	rMsUQacDSHWEVQMquIIkg9+AUPXJMSLyj2tUk+/Sn/+j1ajC0ek//sHpOTnjG3f5t2TL3y20zHy
	4bTjswG0hiIy6h8o70G56pCbKcsTM2e25sl7XPOeL1oGJfASSVnRQoqbCzyZSvWEvq81hC3Te0T
	auia5npYCeslViK+6OZvSPIEUVlZmiNrELjFzOEx012s9wxhbTvb3oAlIH2mmAEV6dbVFLadPbM
	pymc4ib8kQNs+lzdwcRLRpvVeS6OV+86dzxyVKpREGNXhMr3L/QzgXdmCO/G1LcpUNdlpJMOEd6
	dLUpBqiCNtyE0CTZUNZZZK4NonwLglDGiEBXdsKlaz/SU5BKXIMMX7+Nzn9zzGur2ItG/7jCFMW
	mYi0INabmvKxRD1g6gYVimRmriXdK642HZeosXZ//DRokskBHAArTFwt0QT6w=
X-Received: by 2002:a05:701b:290b:b0:1b5:3b6e:e1ed with SMTP id a92af1059eb24-1b614dfdc81mr1436158c88.32.1796963083162;
        Thu, 10 Dec 2026 20:24:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm1370765c88.14.2026.12.10.20.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:24:42 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Jean Delvare <jdelvare@suse.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 0/2] hwmon: (it87) Fix limit overflows and the pwm4-6 auto attributes
Date: Thu, 10 Dec 2026 20:24:29 -0800
Message-ID: <20261211042431.787217-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patch 1 fixes limit writes that overflow before they are clamped, so a
huge value sets a voltage, temperature or 16-bit fan limit to the
opposite end of its range (for example temp1_max <- LONG_MAX reads back
-128000).

Patch 2 fixes the pwm4 to pwm6 automatic fan control attributes: their
trip point temperatures read and write the registers of pwm3, and their
auto_start attributes are hidden on chips with the newer automatic fan
control.

Tested on a Gigabyte X470 AORUS ULTRA GAMING (IT8686E and IT8792E)
running v7.3.8, with the driver built out of tree:
- patch 1: the overflowing writes now clamp to the right end of the
  range; in-range writes, including rounding, read back unchanged.
- patch 2: before, writing pwm4_auto_point2_temp changed
  pwm3_auto_point2_temp; after, it changes only pwm4's, and
  pwm4_auto_start shows up and can be written. All values restored.
Both patches build cleanly with W=1 for x86_64 and i386.

Developed with the help of an AI coding assistant (Claude Opus 5.5),
which found the bugs, wrote the patches and ran the tests; I reviewed
the patches and am responsible for them.

Rosen Penev (2):
  hwmon: (it87) Clamp limit values before converting them
  hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

 drivers/hwmon/it87.c | 43 ++++++++++++++++++++++++++-----------------
 1 file changed, 26 insertions(+), 17 deletions(-)

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377026;
	b=f6Kyxyy1Hti3OBOU5N6SfRHesEL7337LyKwR9Dh+T3e2NdY6492Z8Ehnqm+llbFiIrGN
	 5lvi9XJT9UigRU02TQr38dhb4KYf0rR76x6fD3EBqh/MzwJPIeLr06HzauAeZFShTTyiH
	 QSVg9aQkal43RODmLOftrrUyTl/1lYlCD7F1G+59Kfdkm/65zCA7iJ2/EAN5OK9j1FcUM
	 2HXul9GDV108msmOMudFjEHgN5aF9eSctYfpHGlecKCo7epSlCw5M9qmPGVq41G2537hC
	 11VC6jdkXUCVjWJEVULrnLo6Xo6P/dEJl5VFdVHP/X0l1WUFoUWy6b4iGeokMuoc97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
	b=29g4XvSUj/tw0ukeHfdcxpPTk5lIrpQyfNzxBh6OkWsh/cXLsX7i9Tcxayc+btw9DI50
	 m/ZJuITppcOvUvz2dMR/p6vuluJGzelDm0+K3fZP+L9Hs420HikP+dpasmXssL6qJQik+
	 e6RRCSg0ziTtwSPzDKIcEZwYADV1SFcRBugtBkpa2O8Y2f796phV6GbPYFtigv2w3EFg6
	 /XvthsXtQI0/VX+blGF+RAQ27MDzjQk7V7lAibBK3LM9BoEd34fk/dpcFxB2+OAndQPtB
	 ukpT/4/nkgFrkAUa/Ecmt2X8jx6gWPjDUwxYx+nlWQft3JC/n4wM/bJkDg6Z/sWQxmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIbaNKER;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99F0606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIbaNKER
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so9199675e9.0
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377024; x=1797981824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
        b=kIbaNKERQFFry90DDQ0Lf41d4fXK7XXBsu2m+b4m/eXXuTKXuLSmSWfnApnzO577fF
         +9MjQl4JhnD4jGHRTcAqRK/hmZGSQzeUNiB6bXoZofZ0rq1PefmY6TGDL4ebwRoGvx8a
         BL5E7PV4C1IEyjCr7LaSL0ZBYmSo/ASBwLfss6SNPdDdpau+jHxpJdzvppOTjvKdH7y2
         TIQRhuO/zEP8F9OqDehaKea2HlxSKwgkfgk5bZ2QmQ3SBnm5UUH9SupFhaDW3iEWmEUh
         iG394ZqIxLIDsNl++mifm7RL/3KXAoPrsm+7dM0fY4jD0uLWt3ayI61SN7hgYAxwfAXd
         Udcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377024; x=1797981824;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
        b=UblG9LhuFUw0Pc/LKkDSocHTBpcr3jsg2uANoPozFuy6OQ7a4hxaUWPGdp6MC8wnpx
         8U1GQYn2F1UDNplgyB5u1vKWHGn/friWlHPA8ENJuDN1bW7WESP1u+2UdWs4516Ih3/4
         XW0EXwinbi3pkeYkeo45PRMpjHHJ9wd0k1i/Awh1OpTMlhYUkB9ziKQ+HXCO2hUMdpPi
         pwcV/+41syAVnRneiaZizAUhKb2onybUa0Y3+aqa1EKke7/g+Jgqki/j3r8eDh+eZmxr
         dz8eBRiZzLCSHngkexpmDlNcOd3emXPvU3QiaCQmJe0vH/5bF1Y2rjK03n0c1h20MuPx
         WRIw==
X-Forwarded-Encrypted: i=1; AL+hErG+W8AulwvdAuOOOdWuzHXpnI5JALJ4WYa/I/Ytp3RK2N/pS/o/CXH4WLohJRKKtTZpS4BSgJoOZDFxIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXjGiIYAQuGLP07sjmrAgPZyBCa8vtEhgMdDntHcm2wGNKdN1d
	uc0exSxr3VFo4xr2kCPdYioynVE8a983DB9a5jjKdvylyWRcCRX49hP7
X-Gm-Gg: AZFdTZeeXoC+MhvnewnBBtncRSgxDVIOMTco2XOuIwSdaNs+3+jqwOqgeR+pHz5AGM8
	858h9+vqeKVTL40wLCEJmdNW0FtkYNqUuB0diVG/15H9+DvFs3ZpVQHiIIHPK+WzuyGaTpN0pT6
	myHrLHj4jj9iIqomIN1xgqmo3WuVyP17myOPIGwAmUaK02XufY2mZZ3IxAfvgpkQGoV++bhy/E0
	Y9mjpfRHgfRg1028FkQbmN2eSfjXviNevn+QYiTLTutY7z6b4nJEDFbem7HAPumZS4P0XLlIuct
	Qaa1At6+Czmy32DxgW9m5mmpWO4r601UVneVW5sjtmn34//Ya2CKp596Z//eiH6zT3gyU9zQlEu
	vDdbXKg3ApCKGcEm/sN7jH6+1zwYa/oLismEsMG1BTyynemrpxI1rRpITttZJ9/JkPSkKo2qLoU
	dzKdymldnwTfBbSl1cNoTnj71kXTpaLZaG/mng9Bft0yURehqZdtejIG2aDBLrZbST6826D08TA
	tzyW62PXObHOitxxZoCDaV4mBoL624zTg4MJlJrizwGZ/mqyP7C7fKhvgIX2NjIo/CHJKVhMrab
	MTNDtpe98lSPK3vMBvisZTF3wJ9DPMmn832kHXXExtXJpcSLWaNyDKrANySaSPzTwTbJJQeLTeg
	SIVzpRHObaEdR53VtkQd27EQwmIS4FjKH7mk5WZQcHnWwkbKOHa1FnkPaAkcmhUcIPwEu/BuTZz
	YP9CjFf+qvcZSdNXBwaf4/mZKj
X-Received: by 2002:a05:600c:34cd:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bd936c6c12mr8453865e9.13.1797377024279;
        Tue, 15 Dec 2026 15:23:44 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:43 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the MateBook 16s
Date: Wed, 16 Dec 2026 00:23:36 +0100
Message-ID: <20261215232341.2420890-1-christophm30@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first patch fixes the charge thresholds that the huawei-wmi driver
reports on the Huawei MateBook 16s (CREF-XX) after the battery protection
has been turned off. The other patches add the missing EC features of this
model: the keyboard backlight, the speeds of both fans and the turbo mode.
The last one silences unknown EC events.

Everything is enabled by a DMI quirk for this model only, as I can't test
on others.

The series was tested with 7.4.0-rc5 on a MateBook 16s with an i7-12700H
and BIOS 1.25: on AC and on battery, after suspend (s2idle) and power-off,
and with unbinding and binding the driver.

Christoph Müllner (5):
  platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s
  platform/x86: huawei-wmi: Add keyboard backlight support for MateBook
    16s
  platform/x86: huawei-wmi: Add fan speed support for MateBook 16s
  platform/x86: huawei-wmi: Add platform profile support for MateBook
    16s
  platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s

 drivers/platform/x86/Kconfig      |   6 +-
 drivers/platform/x86/huawei-wmi.c | 372 +++++++++++++++++++++++++++++-
 2 files changed, 372 insertions(+), 6 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1


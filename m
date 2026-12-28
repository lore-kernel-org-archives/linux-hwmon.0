Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468716;
	b=eyBkDBgrtkqQQurIIzYfuTrXBncvqj8UNnuQ5OU00oky+gTqpUBMXvO4eVyDTKLxQ23y
	 QUIjEvz/M5FewJbMOZEuJZpF9qfp/qgFAzZ7yOQHQbFl254o6UC4i/lQrA0ZQruMbtSwZ
	 Olbbz73W6QFFD8sXtMV795g8JrN+xppyihV5f60tdaqYQajeai4u7h3zX3Nqkijd0YGvA
	 MvZynM9dJ9ZoqAq9F2Vhz/Te71mIc9eVit2ThPe0A1wEzJRBbaLTZmtOr1v8O5qQ2SOCO
	 XBKebLBxCb+UCwdKb5+NX70GULpBq+IMcHThunWsnQ1J48fPGn2HRWnwmNoRrGoD+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j9lB6tV1heitehrCfmGgJumd8tItnUdNSh6cWTiaKHY=;
	b=1ZxQybgvnjrC5Ws/SaMQ6yGPi6z3dWDKEMvZuQR08Base6uNGy0EdSu2yd83nzCPFDot
	 CfoFtRddxF6nejr8p8mwAtTco/IGoa3p2UHs2iraYywjFqfIYQXEovIwcX771HSxaDCko
	 sMWrbalEZV0a7GDUlTiwuLv0VnpzTVuTCsU/7A8+Z5gdOeHGwxHgkguBmZGoDH9O1HJu/
	 WT7z39q9GSEgOxQlIFWfkjvJsczuBuQI5JOsIrzpPKbEYF0X2speZeT2UfqYU4Xi5lQDN
	 ZFgK+4kEJvuGfehg78BIb5RJSnnJiJouXTDkPhn4Kj1jZyuO/Kqwo1z+ZSgtIcfxheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IQ/2zd1F";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59181606A682
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 14:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59181606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ/2zd1F
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso38195805e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 06:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468715; x=1799073515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9lB6tV1heitehrCfmGgJumd8tItnUdNSh6cWTiaKHY=;
        b=IQ/2zd1Ffk1gVwloZxP0TJH38aRPeheuH6h2yOcsjGVvltfmDnKszM1lJM0GLuN2Oc
         LraQNm4t9OLqScnRQHT/IapxwPtkjUY0Dx83kH8emQEBGoprJfE6vgBn9FyZKOO6oSl0
         v/FLlOo3YM4qg3HAvPwJtLESnbyH6arCzbLIedFI5xUCRMli/j08dL0odlCS4Kvw0JKO
         rZMeOkYKYydASABYUoAlIiTZLGbFXkjdTKRWDH+7kKbYByUUHnGwyUyHV39Qa+1CHxpc
         E4aa3sRp4LjwZ+8Vx0F/gqRcnH2O6p39gtmiG1IX9FzzSoGCGguHra7Oir6A3jAxMpXa
         arDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468715; x=1799073515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9lB6tV1heitehrCfmGgJumd8tItnUdNSh6cWTiaKHY=;
        b=FEuBGrd9+Ebbe5dyhwZgEica3pb3yeUn0LROmVxUxXnglpdlIFzVndkD68mVfI+dBG
         yF9byn4DnNyM9N8N4dV4ortSEd9me6gztrrv3OLz2WnV72Veb3r8yUS+M0UOz4GWQbFy
         9b0SepALbI6m6TscqevNmATcsC7kWQru9QvQo315XPuj07ciOt3qmUFZC2yvdClyU5s7
         3LX6WxdScSVLGn3TEfLZjL/c5kFqkMoEJCjAwRmm+yKzaPxIzqRbEY0J8Kvrq5zPmReq
         mnKNtIPZuxJS3j0wK1O0UBtzhny2m879w/mNq+xPfy0lnko4Kz9DFarUiO1sISNWxpoC
         AohQ==
X-Gm-Message-State: AB4q+uFlFZto+BDb5rdO37M/TxUcacUB7N9WNU+VwDs/rLi+BJp1xijE
	fHDPuK3rbtIEM0tjkea0S9MV+SD9tN4vL+9SG/Ltw3OBi4NWoxUp6vnn
X-Gm-Gg: AZFdTZfTcQLTiHq6rALcu/zHi03Np4Io3Zq+AGetW54jeOp2IxpUvBV0WWtYQAFYE3s
	ed0xgMZIH7dGFqnK+YoanC24sNew+yFW/JnuvtVkoquDHutposoQRpldHA01ZZfOjhbnSl5S3Sc
	z94iLlCoajjhb1pdm68qHpkSHDgWg41g8IcNf0rMcjx5jzODmrI41BFDql5FNtL2S1PnaMTlOx9
	deJyAH3HCt5ZdumnB2O56PVzYRnSTT5r9goDHqIIt22zvfbAacja0PFegh8MJi8gpz4WYe7sE8/
	0nDk2Ev3Q60EVpm09MoGeLtI5tRvheF4RzsIQLS6X0zt7e1wnuA9G4jPXHPcCa0QeifbH8jh9uC
	/6051hpGfiXVHwA1FdptQ7/FOPSx2U0twoUhQ814b4CH7zOzbqCHz3aElaiDiIKyGfDGC/AsKeN
	r3Ml3mzes0xTiQtA4MKpyG/bEGhDGUVUf6Ss30n2xkvTbJaeV0YnKtqurTtz5XKEVmuuH1uKfRs
	BY/LqKOSySdmvCRpnDMBvyM2Oq3HDVIFw842ce/ssEQQkSntD3jbJLpQEcP+isw10/XKLmlbcVF
	HidZU4A3Gq/fMtX7TcO56tivnCZMwwyX+f1STI27JaUCFg+3x1ljmGoH1hA7nEcbm1J6zRjwuAS
	cEHDeC6n+x97Q50fu13feyHqTmQJzLvovDYO3zQChYMW/tBIa9QUnmGUSo3kTSysUjLg3YwNFaL
	SGs83f4ReQSYz+hAKPMd3qOnwSNM9LwIr6Dvzwo1cTMwxeS43aRhBDxAQ=
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id 5b1f17b1804b1-4bdd6324795mr283737335e9.14.1798468714556;
        Mon, 28 Dec 2026 06:38:34 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm33165414f8f.43.2026.12.28.06.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:38:34 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: [PATCH 2/2] hwmon: (yogafan) Add support for additional Lenovo LOQ and Legion laptops
Date: Mon, 28 Dec 2026 15:38:31 +0100
Message-ID: <20261228143831.1546358-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <MSG_ID_0>
References: <MSG_ID_0>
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

Add DMI quirks and documentation for five dual-fan Lenovo LOQ and Legion
laptops based on ACPI DSDT/SSDT dumps from linuxhw/ACPI and
LenovoLegionLinux, cross-checked against hardware manuals/teardowns:

- LOQ 15IRH8 (82XV): 2 fans, 8-bit x100 (PC00.LPCB.EC0.FA1S/FA2S)
- Legion 5 15ARH05H (82B1): 2 fans, 8-bit x100 (PCI0.LPC0.EC0.FANS/FA2S)
- Legion 5 Pro 16ACH6 (82JS): 2 fans, 8-bit x100 (PCI0.LPC0.EC0.FANS/FA2S)
- Legion Pro 5 16ARX8 / Legion R9000P ARX8 (82WM): 2 fans, 8-bit x100
  (PCI0.LPC0.EC0.FANS/FA2S)
- Legion 7 15ASH11 (83V9): 2 fans, 8-bit x100 (PCI0.LPC0.EC0.FANS/FA2S)

All entries reuse existing yogafan_config structures and are placed
ahead of the generic Lenovo Legion entry.

Signed-off-by: Sergio Melas <sergiomelas@gmail.com>
---
 Documentation/hwmon/yogafan.rst | 17 ++++++++++++
 drivers/hwmon/yogafan.c         | 48 +++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index 73856a2ef..bf24089bc 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -120,6 +120,12 @@ immediately to ensure the user knows the fan has stopped.
  81JS           | YOGA 730-15IWL      | 0x06      | \_SB.PCI0.LPCB.EC0.ERPM        |  8-bit | 100
  83HM           | Yoga Slim 7 15ILL9  | 0x06/0xFE | \_SB.PC00.LPCB.EC0.FANS/FA2S   | 16-bit | 1
  83L0           | Yoga Pro 9 16IAH10  | 0x5A4     | \_SB.PC00.LPCB.H_EC.FANS/FA2S  | 16-bit | 1
+ 82XV           | LOQ 15IRH8          | 0x104/137 | \_SB.PC00.LPCB.EC0.FA1S/FA2S   |  8-bit | 100
+ 82B1           | Legion 5 15ARH05H   | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 82JS           | Legion 5 Pro 16ACH6 | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 82WM           | Legion Pro 5 16ARX8 | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 82WM           | Legion R9000P ARX8  | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 83V9           | Legion 7 15ASH11    | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  *Legacy*       | Pre-2020 Models     | 0x06      | \_SB.PCI0.LPC.EC.FAN0          |  8-bit | 100
  -------------------------------------------------------------------------------------------------------
 
@@ -188,3 +194,14 @@ Contributors & DSDT Providers:
 - **Lassebq** (YOGA 730-15IWL - 81JS)
 - **msourada** (Yoga Slim 7 15ILL9 - 83HM)
 - **geniusss87** (Yoga Pro 9 16IAH10 - 83L0)
+- **derekhilborn-sketch** (Yoga 740-15IML - 81TD)
+- **repinger** (IdeaPad Pro 5 14IRH8 - 83AL)
+- **Elsensee** (IdeaPad Slim 5 15ARP10 - 83J3)
+- **fakasheh** (IdeaPad Slim 5 16AHP9 - 83DD)
+- **Magniquick** (Yoga Pro 7 14IAH10 - 83KF)
+- **Navon John Lukose** (Yoga Pro 7 14IAH10 - 83KF)
+- **kennysgithub** (Yoga 9 2-in-1 14ILL10 - 83LC)
+- **LI-JIA-EN** (Yoga 9 2-in-1 14ILL10 - 83LC)
+- **crabsgit** (Yoga 6 13ABR8 - 83B2)
+- **magnificar** (Yoga Slim 7 14IMH9 - 83GM)
+- **dels07** (IdeaPad Pro 5 14IMH9 - 83D2)
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 0dcd8d07b..9fcea72eb 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -379,6 +379,54 @@ static const struct dmi_system_id yogafan_quirks[] = {
 		},
 		.driver_data = (void *)&yoga_8bit_fans_cfg,
 	},
+	{
+		.ident = "Lenovo LOQ 15IRH8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "LOQ 15IRH8"),
+		},
+		.driver_data = (void *)&loq_15iax9_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion 5 15ARH05H",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion 5 15ARH05H"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion 5 Pro 16ACH6",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion 5 Pro 16ACH6"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion Pro 5 16ARX8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion Pro 5 16ARX8"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion R9000P ARX8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion R9000P ARX8"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion 7 15ASH11",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion 7 15ASH11"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
 	{
 		.ident = "Lenovo Yoga Pro 9 16IMH9 (83DN)",
 		.matches = {
-- 
2.55.0


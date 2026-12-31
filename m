Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690308;
	b=I8f+ZXLUyOp5loGEfjKQyDooNu4YOEPL4n9Hjc2RatzgkOS0C97/XKeGuRrs+qb2ros8
	 q8vW0iGPZ2mn039Bd3/CwU+qs86pthEjx7E1dwHyDJG5OWKX/om0AfDlVRngfrRjLEx1M
	 FIZxc5I0b+eztgp/79j4Jlh2jTKkh+QFvUvJTx93zmzMDqt4gbAr4bqurN1JvHWgDa9KS
	 lMH5LBbEyUYargD7ffBUXtS6EBPTzVoGC0oSV0sO2n4ggrOFzgsooV0OzR4jQGEaQ/x2p
	 RRMeTaTeB2RtzFufUYdiFEIlPxrtPTDEG5MVGN0BLOe376gE7gTay1UkMnnNdIRXKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fxlb2kdME5aVBu8m5/f+dnvUKGeuJEJO81ZRhT7pMtw=;
	b=VTPH471ClTUne4qfMPRFy0UB8aDc3CYa5SMlld08r9sklXJA/qeU3eXz7Hwq4gZGKxV8
	 WDjbwmCbeXiw5vMbR9bSzQNRUm+juAIw8iShJHSx76GoZi0Ylg0lFNe/J8pp9yf8p0cx/
	 YyzEoyyOEMTu2go9sduFCO5gOmRPCuRBNyygnpE+AsZSxfPEhyUifaPIgWm8JMsUSloSP
	 79Ge3JpsbH9U3Kd9LlVZZ4pPzBn6tu5Hm43MPfh/X4meCbXX52BB+8mTy3/zwd2uI8QiU
	 dpbR2gFs3ouBAJBVHuVKxQeG6VnKeVjzgHIsHpnjZd5MfluAEjbUWPoS/mbbXWHBXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT5uCMyX;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532D6606A683
	for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 04:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT5uCMyX
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1c633bce3c7so73974c88.0
        for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 20:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690306; x=1799295106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxlb2kdME5aVBu8m5/f+dnvUKGeuJEJO81ZRhT7pMtw=;
        b=TT5uCMyXFwccX5n3avW/qkHWrumtaRRJrsd3CfVXlIj/bIEGd0KpoxWiOW+DS9GxIz
         BP/3lX6PrgaUB3vj3RDF5ARUI3u+AExR6LlGTPLv4+yoepAQlgOhwVios7mj99AIHChI
         z0pd2x5Su4avdMvS+Z2LAfCwY8yGQ2npr+0MBYhys6HTHvoxh71RG/UVAJ03PtwyqIir
         ogOi02MkpvZWZPPsnUfwpVTzNqmIq+zyQmBNv31XsJ++PfQL8gihImhdl/PO/sFSGstX
         7F2+EFnKrmiccOAsZlDfldtjkcx/fwhjXayyv/K76+H/ZA1woeLhhddLb1FT9xh7lPvr
         lXTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690306; x=1799295106;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fxlb2kdME5aVBu8m5/f+dnvUKGeuJEJO81ZRhT7pMtw=;
        b=y9MLdQ7UzJ9h4kw3J6pnpG/rGcE3fFrNm1N3Efn3q7E6J2g5OuCBAHP36f59YYaYkL
         JuLxoKbvZ1KnvmrE6MACfBhgq9t/cA3/C+qeQKPN9G78lne//mHtlqY2ZRfgMVH2PRn9
         vYlxjISGeZC65Bkwgbi9ujGSrS0yDmsaefZVu+PFQinszYYGFOONdIoP8E9PnLguGTRj
         dISA8cegivi1j6SlkYyZ25RI+DCV6q4FNUVK59txATCZRzNaWdktSCO4BV7yDbDF5CY+
         T90m+uELFqQ+rGnyDdmMpetTfnKH6HHXrc/jSkot4HX2pFu7DUIoN5jNwP8nW5cjgw3l
         +abQ==
X-Gm-Message-State: AB4q+uGJKlEDvaAreQvtRqdMwqYBapAkKSIYwfh9ABBXdpMexiKAxG/g
	IdtrhVyxqceFluG6rgYvizwglMHc3wC5POi2HP+zCGsR5lI/EHuY1h76
X-Gm-Gg: AZFdTZfjgcrnljiAfFU1SxhJ8P5WE7BMNamMhN/z9WwWTHlBeO9sC+K3apqgtm8DAzT
	849THa7I3GirLyo2/lcb5a4BXR8+ATBcDA6j8Yrr0rx0SJReqUTBObZ0QEj3hUtt3JiqoQaAUG/
	SQ0iPk5klmyFdEYBjUCHVeoE50yHJ3NfQ9TjXHdBWMbhmeaw4VhsOp9tGMPhwCavlCxwxkDCG5n
	ACnqVIl/7/weym20CQAGXMkNfllgMwY2sJgJl6WjMwPfgO7V8bksBfoHpuV+lDz2tuIajqyj9Bb
	L9bP9U6fh73/X4lQT6gq0bAMjfgDnkBP7P37tmg6NrRq20XPl3Pw55c0MnYVBoGhyV92vDLG840
	crkg4Tc+A46z6LzYzsfZnVfiKFvZTpjS+idcfUZtGVdOt11d4LYiHXJKoKOHCuuHrMYUsJbKGCP
	mJrllVQcvP/rEtP+NwDM7Hs5x34rCBdE/cS4b9GtnVhoNlRRv3ZWMzlNq7PczsZHLvrY3fBU/Se
	212PswI9Q6NTSD7A1fUO6Zv6YJUCmbYuK5MKA7+IoE8LXsIXwJIgqda86nTK2bE4Bu21D0BMFkP
	ShRP7+pivO90FkWqasIsq0/jvyGyifjLv4N32zkCZyriNQ==
X-Received: by 2002:a05:693c:a892:10b0:38d:1ff1:36b3 with SMTP id 5a478bee46e88-38d1ff1430cmr28618567eec.1.1798690306231;
        Wed, 30 Dec 2026 20:11:46 -0800 (PST)
Received: from fedora ([8.220.206.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm43783963eec.17.2026.12.30.20.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:11:45 -0800 (PST)
From: =?UTF-8?q?=E5=9D=87=E8=BF=9C?= <lijunyuan482@gmail.com>
To: sergiomelas@gmail.com,
	linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org
Subject: [PATCH] hwmon: (yogafan) Add support for Lenovo Legion 82WK
Date: Thu, 31 Dec 2026 12:11:30 +0800
Message-ID: <20261231041130.514646-1-lijunyuan482@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Lenovo Legion Y9000P IRX8 (DMI product name 82WK), also sold
as Legion Pro 5 16IRX8, matches the generic "Legion" quirk, which
looks up 16-bit tachometers at
\_SB.PCI0.LPC0.EC0.FANS/FA2S. Those objects do not exist on this
Intel platform, so probe returns -ENODEV and no hwmon device is
registered.

The DSDT (BIOS KWCN42WW) exposes two 8-bit fan tachometer fields under
the EC0 namespace, and the firmware WMI fan queries (feature IDs
0x04030001 and 0x04030002) multiply them by 0x64:

  \_SB.PC00.LPCB.EC0.FANS  (fan 1, ERAX offset 0x06)
  \_SB.PC00.LPCB.EC0.FA2S  (fan 2, ERAX offset 0xFE)

This is the same layout as yoga_pro_83dn_cfg. Reuse that config and add
a DMI entry matching product name 82WK ahead of the generic Legion
entry. Document the model as Legion Y9000P IRX8 / Pro 5 16IRX8.

Tested on Lenovo Legion Y9000P IRX8 (82WK, BIOS KWCN42WW): probe
bound, hwmon registered, fan1_input/fan2_input read 1900/1900 then
1900/1849 RPM. No EC writes or fan control.

Signed-off-by: 均远 <lijunyuan482@gmail.com>
---
 Documentation/hwmon/yogafan.rst | 1 +
 drivers/hwmon/yogafan.c         | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index b49dbb3ad1c5..5c828dd4eca1 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -94,6 +94,7 @@ immediately to ensure the user knows the fan has stopped.
  83E2           | Yoga Pro 7          | 0xFE      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  83DN           | Yoga Pro 9 16IMH9   | 0x06/0xFE | \_SB.PC00.LPCB.EC0.FANS/FA2S   |  8-bit | 100
  83LC           | Yoga 9 2in1 14ILL10 | 0x06/0x03 | \_SB.PC00.LPCB.EC0.FANS/FA2S   |  8-bit | 100
+ 82WK           | Legion Y9000P IRX8 / Pro 5 16IRX8 | 0x06/0xFE | \_SB.PC00.LPCB.EC0.FANS/FA2S   |  8-bit | 100
  82A2 / 82A3    | Yoga Slim 7         | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  81YM / 82FG    | IdeaPad 5           | 0x06      | \_SB.PCI0.LPC0.EC0.FAN0        |  8-bit | 100
  82JW / 82JU    | Legion 5 (AMD)      | 0xFE/0xFF | \_SB.PCI0.LPC0.EC0.FANS (Fan1) | 16-bit | 1
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 6fb7960ddeb9..2cbb514f1887 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -395,6 +395,14 @@ static const struct dmi_system_id yogafan_quirks[] = {
 		},
 		.driver_data = (void *)&yoga_pro_83dn_cfg,
 	},
+	{
+		.ident = "Lenovo Legion Y9000P IRX8 / Pro 5 16IRX8 (82WK)",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "82WK"),
+		},
+		.driver_data = (void *)&yoga_pro_83dn_cfg,
+	},
 	{
 		.ident = "Lenovo Yoga",
 		.matches = {
-- 
2.98.0


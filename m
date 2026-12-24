Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097684;
	b=fMak86U/jO+aFdXxw8h0s7lNsfLSPDI1wZqtVNVafxeflsK01ZKi/W5Zo8+STOG9eTXl
	 0ZNf6MTN7DKttRxAI/fpVhvCj0TH5Ts6v4ICFGobxKZV9HULuryYzdsb+DpRYzlgL1cE5
	 2FKBvEQoh0ikMeLQnti65pittwbqa2tdk4EnqgmN3z+GLA/0dVqDmXYQstxxQpFKe8jaR
	 p/fJICAH47Jaa5KupY3u9+9mRTqS7uXyVvmMY/SEILunyZi4KxJfEeEsnF7sptaVEvGHT
	 dV+fiT8CZEWw+PMs1pscPxqU61vSxMuGLsNZwC69licpcXZEeJ6uBgqbvewFebR/UkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
	b=1C8jtsI2R0PPekNY68qdqhAS3oWOJI15IfVmCQR7HIFmGXbGjJuo9yFH9APqLy9nT08J
	 lU07ceTv0WV7fIwpIZiyHO6L8sY4kvywrNnhODsdUuc7ZUlihCKOdpWldaOH1f9FlhPpQ
	 TWbenChqqBl8C0dPhU0/Hi5Pp9x3V09Dtme9gLMyYXy5/fSwHohD1TgIt5DwRgQUcvUHb
	 oMQKoHQJMajFx4mDo6iVA6WH4GE7uGzl4VYbF0RTbPCd9gG+ucopbC68lHExi81dqVZa1
	 IO04ZVTJRipMJaVxRH2SL1T3TAj1zdxe75L7Ex0GKLGymEDja1bPFmQt4DrH4HOtjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9B4606A321
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso5176677eec.1
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=DMY8xOhQY1AnztBtLBzU4t92Jit2qSnNBCMPsmRxB3qjiYuK6wKdtICIxu0GmAkTlu
         +YZmAbbTOtDWHTULe8wwF/TjZJ3tukzQSRc1YhuQACYPbWiDIzgloikK2IJmaZABhSvt
         ih2ppGzUg2FVBm8+mXOc7f6cBUXu/LGV8PTxjApoeJdOlXjfUr7Kt4p2F8utdE+KxIjF
         HqNX/q6HMx/Igh4AVRew+6FnpBvUK/oVpplzWtKwlE3OaFch/ezVS/ILXtcFI1Rw1q7f
         EP54BqhIv1id9DbB69My3eO4fShow2Wb79CQErajcZYzh97NDObhvQT89Fpg5H5YN+Bk
         NwAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=2rNdqCP3qIwre68Jj7MwJUOAlNWcXKMUysGQGeAiEuEw8aGj6xckc3Y1mSSCdXAyVQ
         GXDrSOGakxEYGBK6kTzG/5AFCfQ0/fU9AFcJRM4uInr76LmJ5jEEnDTNjBUiCKHi8ZNf
         eiGkpCxFP5bnFjKSsAsun0w9Vly5DpKyDDw7X9+iDCewshU05JEZ6TltPFIfE7tVr0Jf
         walpb9jyIuqUDl5vjAiqu9TFVRM0Ss8JRJOU3pI/y8XeT/6Ke35gcaQ/z/lGbbSygQYw
         zYFcvK0026OVrT9+VKNss2V7epB9Tn2MAdCs365wxndhUjAftIOcdilgCP89dFgCF1UD
         d6cw==
X-Forwarded-Encrypted: i=1; AL+hErG11NZ1dlzfFKHTVAETVnGhrCPH78kQ/a6Jc0aNCVJlvBQNwDycPG9ib36t8JEc/aNccxdZ2SpcgRdQbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+WueX20coUncA2DII5qF5D1UmpKpdPsFf1BohibvpXgRNttZn
	3/k/xLrz3YPRgpZSirTp6YkS+MbLwSQmv28Qb2CpydfML+H7ZfWyqAyj
X-Gm-Gg: AZFdTZcnh1dj4wfV/8uLYa8X1PuFiWhQEl70Frj88o+cJwXDxP5b2NaIp4/7OPGINAd
	a+HCj7mP++64ZOD5e1aHL+Px+sP3mec/dW73j85JlzNzXeTn+GvCF7b4mqEN1cdz8u10ere9EXm
	R0Vuw+WNoymjpQJ82Ujnz9JN7EF5iN8nUqnMdRbuc8BQq7bKa8oq8EGic7BOJYg56UvpnGO7J1D
	HpZQ0FEFRO5YQKdBo3kmLvg6e/q51dylLp67/utAAaDixhlMuRZEZr3UXaAZdfe3MvuJNNE6Hbg
	XPgw+cnxMqduQnwnUwhTN+sPuv3OsTgf2SG1YKoIDyN8+rzBRwahWQ661mMhu9CP5QWhBDmluxs
	QM4J8fvm6VhuyilCS06ZvRzfJdnHWarMooRIMfQWkAmNWUy9IZTnkZUrSoG+HrZCpOrXrXkfxBH
	mXPrgCzQ3ZwKavTJ2DOkE7qzhAwWecaHJ+O2goIDn522oMbDd/ToeGv7NllwwuEToTqgofJ4Ek0
	tBdzvPd8wc7juFQi6mLpzBeIs7IW4WrjIAVgvPlkHmg3WVjk1/NwlETQoRIqEskr/kzcymiOOM5
	fVnRGPALhdptel1YNO1hUHvGRomnMJ64sQZOhpPUXtICCAhU5mlmFVnktIVezNz2GNZ7leyDc7C
	oXL0C6d+QFUvRefeOfEMR0xsIMzFNBzVRAgUy7c61uRFGFasgLMCJKlbmdvbgidkazn7VbYL62y
	as8o80t0TIYNM=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0


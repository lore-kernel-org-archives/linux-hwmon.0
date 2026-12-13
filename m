Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182479;
	b=LbXz9sUH19VPjHnqyLSWbMkeYmBl2z1cFKgfQK6nRzIUOYD6cDFghR0riN4+ZDPxqBHT
	 Z/udnFW5Fl+iaSKAP6ZLnrRHJ33DeOYm4t0Je7t4X135cymWOK9FQ1IdhSQP38zyJJbHC
	 rmw38lM95caio1qn8eYvCDMc5LoqeyQpRSoWYVmkMf7rEr4J/2e9aR1w1k2F5sR2EbyC8
	 THNSNA+S0+b9eaGNMoneA5oCzvA/dTGkvhYKebJ6C7LQJi+ZPXK1zZtbn5a4cZ9iHHG+s
	 GqZHP6gDLyCyrhl3gzs1gdXmPI15AZmuvROjWFKP2NuTNEXw58PgUj/VZTi8PmAmWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182479;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ln4p5tulB/XJnpCXLFBX62aECLob9baq7aXisEOBk7c=;
	b=gbyrA+1T23fQJgYqatrtF2fwtOmr12c3+88rBKjVtBU30wcbl94fHSiqxqygp8kf5FGU
	 XwJs+n96sEMyV1MUu9hlSn0qLUU00M9IgF0QFxxYVWGTnpxVcBmXdas80sQlNQeRcoTIz
	 S2c6D2eWpemWtac+DevrhdkD9y2MGuaGQXR5HDQInYbKvIUTnDaquZVL6VM8q5/2n2XzQ
	 ZBoHI71JN99+o5YfvkvJqevsCjyvG7shnUXEEA/f6LrOmAcpspf19NqcXIj8AJbDy2lpV
	 e7niuu4s+gmJZbTk2z5p1HIlhTRFLLthXbqcvu3/YpsKbH6Ntzng7BgoPXe3InTNfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oYi7RjyZ;
	arc=none smtp.remote-ip=91.218.175.253
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9143D606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 17:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9143D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oYi7RjyZ
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lkHx7sA6k5ycfYjVCohd5m3VyZCqnBB85nnNwdWt7Ak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797182476; v=1; x=1797787276;
 b=oYi7RjyZyOX5yzX0PEM6yTsoe4PkrxLILAwOl9XhgMzJk82RS+EtlvO1ogsPXAHxaLZ4jqn5
 x+chLSF3D9tcuGp7D49qX87aBmgn+b/BF8XnwYzTj6r2EQ+oVXqGZ2yLe+EiP2be6WLqgYJeNZj
 d6RVwpCag1C+GGWfxchRIPWo=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dcaf944ab6eb7b99;
	Sun, 13 Dec 2026 17:21:16 +0000
X-Mizu-Trace-ID: dcaf944ab6eb7b99
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v2 4/4] arm64: dts: broadcom: rpi-5: Enable RP1 ADC
Date: Mon, 14 Dec 2026 01:19:54 +0800
Message-ID: <20261213171954.86438-3-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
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

From: Stanimir Varbanov <svarbanov@suse.de>

The RP1 ADC on the Raspberry Pi 5 takes its reference from the 3.3V
rail. Describe that rail as a fixed regulator and enable the ADC.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cd..e387d6df3d9b 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -16,6 +16,14 @@ / {
 	aliases {
 		ethernet0 = &rp1_eth;
 	};
+
+	rp1_vdd_3v3: regulator-rp1-vdd-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd-3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &pcie2 {
@@ -41,6 +49,11 @@ dev@0,0 {
 	};
 };
 
+&rp1_adc {
+	vref-supply = <&rp1_vdd_3v3>;
+	status = "okay";
+};
+
 &rp1_eth {
 	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
 			  <&rp1_clocks RP1_CLK_ETH>;
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182465;
	b=hVz7w9vIXl2qT8rZFmHqNVt6DUWl4aioA2B3O2t+G0P6oShxkAJd6SoRECeIS78nK+JK
	 Me1yLPUY5BNcLD9SZU/maBTZf3aDvn4gwQ4veXsG/EG/DQRhOAMTvNrEgbr/1qSGycqK5
	 DdUl23SJKH34Tt4UKnU5D/NMBbCgKRGJRAbb16flyOwU9oen120njRkTbper5stUp9dUz
	 FPqg/oN+D+osc7jn2e1LTvOgWkJxMsCZ5+7Bsn2c0nAuoAuweUgF7p/fnCtoBWOd4VD38
	 a7/K5Q4dPesdf1M2fZGP+cA04KPy7D7FcrPW8AikbBjgowYsScjvN40SRKKAUK52Sjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pnQO67ykgS9kOmYLerB/KUB3C44TgXBxuqA+mz1BY1A=;
	b=3+bZXIGL5o/BlyKam+437pFShxGRaHTLEl8mCvtsFBPJ3eqV3A1MB+40FGr0+k4PnaVh
	 Ak1h3Hbtc5cVGszzBkqbqbZA3t1auXdUbUcpdrV19Cd5WEADtjClVtPK3FsbQBdaBoXuE
	 kSVdYplpCfBGQLtJcO9FjpdNRSsm7UDPpMrHkntGpfUphvcw7YZnbwPZ+2lpLOC58XOVs
	 BOSAFtP5km5v59is3JP2Q+5tniXudhRSBZa1aQgqmqWLjgTOrWyXuwfKMuxxk/AmHgBIf
	 /AlOSb4fFmyc+JKp+oxuhbxA2BqKRKohd/JQo/CY5Lo1OZidTnuij39xcNzEFsQz8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lXng5BqI;
	arc=none smtp.remote-ip=95.215.58.220
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3F9606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 17:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lXng5BqI
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wyzIPrY+jb5BZlT5VX23Eub5wVu2DqQ0Uz0HMsud7uk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797182463; v=1; x=1797787263;
 b=lXng5BqI+JDm5RPBmvH4cVHT6JofGEJMH24gyqEyQcLwLupk1IMnXQ0v5qSLEy9AKJREJXxb
 LcQXNTE81RQVir+OOGpMVLOEa4uvIQcr3hZJvgNNUlDm6J4lNKDWp+a9sNd9EvQuglm2TNfx5YW
 wokLG6sxg5TcPU4IVuOhRp1g=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c16afa48fc63deb;
	Sun, 13 Dec 2026 17:21:02 +0000
X-Mizu-Trace-ID: 9c16afa48fc63deb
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
Subject: [PATCH v2 3/4] arm64: dts: broadcom: rp1: Add ADC node
Date: Mon, 14 Dec 2026 01:19:53 +0800
Message-ID: <20261213171954.86438-2-cheng-yang.chou@linux.dev>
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

Describe the RP1 ADC, disabled by default. Boards enable it and supply
its reference voltage.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
index 980a5f3b231e..d4dddc0271f0 100644
--- a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
+++ b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
@@ -231,6 +231,14 @@ rp1_i2c6: i2c@40088000 {
 		status = "disabled";
 	};
 
+	rp1_adc: adc@400c8000 {
+		compatible = "raspberrypi,rp1-adc";
+		reg = <0x00 0x400c8000  0x0 0x4000>;
+		interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&rp1_clocks RP1_CLK_ADC>;
+		status = "disabled";
+	};
+
 	rp1_gpio: pinctrl@400d0000 {
 		compatible = "raspberrypi,rp1-gpio";
 		reg = <0x00 0x400d0000  0x0 0xc000>,
-- 
2.56.0


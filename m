Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267254;
	b=bp89EmYi0tS/P2uqXxH6ZY7gGqQiei1w42piWRF89ZXFtY3KMOtylhGKYDmpV9bubfoT
	 UIPXSPPnuhI/vnxJyx0qI3+FDPnqFEDY7GV7G6a6zsRrVqAXDEI10WsD6WGVoC+rDtgyR
	 Yf2VpTutPyzTPt80NhwiaVtqQ1eGwXsNvx4UTPShDoWfA8ZFSHyMyQxXxM1u0dELmaRqF
	 esrx7pSATaL0IcGl3HMuXDKz98LzoFCliY0/L00PH3hibCghPJ7bAFj35KlMPTz25+Tov
	 NbDjaClxC4f5uWignacXiSh1pfkLuDUV8hNDLSkslg54tj5MRWB6JJtcmwrvl3olHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267254;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qLvjUcx/o3K3HxXvuFaKnkumlrAJ8j8IdGdGF5oVI9Y=;
	b=ANtX/rGAxwOkIE77w/KYtTQvGrrJ4aIvKl2mTMqj1/UTM3vrbahE4N8FIUjgRLiDtDTW
	 HKZ5QdjZDj8U7X30K18f5t6oIGSgEpo8lQdo9JLHZFrl/0VpcoSHleAQQ5FXDzbfvUA/1
	 tlOCKWDh/5mgikPD6TuvNNBEljmo93UppYDuYH6kfGfJPP1oj2Fmwa8MaMH8hvjw3Eu+h
	 bJCETC1Uk8DBTRTchE7gXhuNoxM+FHoATfFE7FV81+Jv5wjZtD4p2xu9nb33QtqdrlLKJ
	 Hvj2LwxBPof/EI98wvJhgmVBWIkHvxHkJmkszyuL6LEQl1VuO/oZUlQeMJHYX0nRIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCBPcO+W;
	arc=none smtp.remote-ip=95.215.58.64
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C60F606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 16:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C60F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCBPcO+W
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RratADHA7AlWPdH0dvsvA0HZedcJu/OLouOw+1qNVKg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267252; v=1; x=1797872052;
 b=xCBPcO+WJvmXLJbTxqT9GRx/Z+Wy/mSPjEB6xiZzLV9EI+x3ajnX8K48sIUWZf13r4kLFnFW
 5ilx0JAQ/z13tCNBtKCfoG9+TS4psVfipYzwLy5gj2Zmwf1mDWfCrbpqnko7VNIy+ubRSggxxkg
 eepe4DhtROcZfaxvCsQBnqFY=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 170830bce145d655;
	Mon, 14 Dec 2026 16:54:12 +0000
X-Mizu-Trace-ID: 170830bce145d655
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
Subject: [PATCH v3 4/4] arm64: dts: broadcom: rpi-5: Enable RP1 ADC
Date: Tue, 15 Dec 2026 00:52:55 +0800
Message-ID: <20261214165301.24998-5-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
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

The RP1 ADC on the Raspberry Pi 5 takes its reference from the VREF_3V3
rail of the PMIC. The PMIC is controlled by the VideoCore firmware, so
describe that rail as a fixed regulator, and enable the ADC.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 .../arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cd..aafd95e1f385 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -16,6 +16,18 @@ / {
 	aliases {
 		ethernet0 = &rp1_eth;
 	};
+
+	/*
+	 * The PMIC is controlled by the VideoCore firmware, so the RP1 ADC
+	 * reference rail is described as a fixed regulator.
+	 */
+	vref_3v3: regulator-vref-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "VREF_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &pcie2 {
@@ -41,6 +53,11 @@ dev@0,0 {
 	};
 };
 
+&rp1_adc {
+	vref-supply = <&vref_3v3>;
+	status = "okay";
+};
+
 &rp1_eth {
 	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
 			  <&rp1_clocks RP1_CLK_ETH>;
-- 
2.56.0


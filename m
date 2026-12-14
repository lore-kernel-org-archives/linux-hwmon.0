Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267221;
	b=d5PMa+WTYuJ76KLfG3fwdcpZ/CanciuAqs4ZaFMLFDCvyQbxAbWhtlJxq9fPW4/eWS/Q
	 m6ToRnanYzqy7L9PtNibzro0UR4VtjwTgoM1fNiH3wOn9cdmkRIKA5TF5RtEUwoYyLsV1
	 mn7dzPTs5/2Y5K2MbNzLlup1Xp+0XS/bgBRR+TXBqOVWtHTFgXi7D/8pjVNGLPb+TM8/N
	 cVYiS27NkvBhZ1cfiqwW0h6W2CALwBjAPip1Wws7shr6ScIySPSuRs7CA2DC1/OXBzR/d
	 o4SRnu8HNXMU1gR05jaYzv1z7mVvWCaNC0/SKE3AA4KsXHtl4oGpsiXtXozoMb8hatg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267221;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Xk9lCfIMptZJCLuIBa2DeSLo7Y5sawgla35219DhZw=;
	b=uzIW+VNSBDP5mn2E6QXPbCOBpyjzndNrBVqkGCYZg9/XcoXUQSaGn84ido67uKLQE/BP
	 pBKs+JWwxeV3k8YzrE9Dle+dakjsbS9t5ipRVUQE2Bs5jyFVQ3gncVp2hufR9fvE87LKC
	 bKkoLX/N+Dka1+0czZ7XYWud3j4Nq1hevn8PZaCPlYw8sChvMj8kNeLJu3yOU3hUX+Fab
	 KiwU/GuvUBzfekmONgv36V27BKrisv0GUl66Uxf6dsQR6ASTnSqGvGGhcHbXi1u5P8hLD
	 U80J/j+KDBpRFP6gdLdfAEOyILgWg+MW3PWPBbTUO0bJ/Y39xF6cTocL7WD047x9P1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W0c3hcca;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B46606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 16:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W0c3hcca
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ew3/tWSWpkc3yHms+c0BfZQY9qYQFyphRRtdqP6oKMY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267219; v=1; x=1797872019;
 b=W0c3hccaMfyn4WdL994Fk4IfrRPML8JURD073r5ev6aSmgK2dAPEp0Ck2qjAuuMr7Qv2S54I
 1fkF6XcL8n2Of/gAcvC6fWkWVf9TOnGiCvXdlfqTD8N4Q2/RygZ157gm1LNWRhfvQc5r/II9hcR
 9BK9Yov529eBIeINtgqHfS68=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7bedf4b33ce20777;
	Mon, 14 Dec 2026 16:53:39 +0000
X-Mizu-Trace-ID: 7bedf4b33ce20777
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
Subject: [PATCH v3 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Date: Tue, 15 Dec 2026 00:52:52 +0800
Message-ID: <20261214165301.24998-2-cheng-yang.chou@linux.dev>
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

Add a binding for the ADC in the Raspberry Pi RP1 I/O controller, a
12-bit SAR ADC with four external inputs and an internal temperature
sensor. The binding also describes the ADC interrupt and DMA request,
which a polling driver does not need.

What the external inputs connect to depends on the board, so the
binding includes #io-channel-cells, which lets a board describe devices
that consume them. The hwmon driver added next does not provide these
channels to other drivers, but an IIO driver could, without a change to
the binding.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 .../bindings/hwmon/raspberrypi,rp1-adc.yaml   | 66 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 73 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml

diff --git a/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
new file mode 100644
index 000000000000..5058af2cd214
--- /dev/null
+++ b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/hwmon/raspberrypi,rp1-adc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Raspberry Pi RP1 ADC
+
+maintainers:
+  - Stanimir Varbanov <svarbanov@suse.de>
+  - Cheng-Yang Chou <cheng-yang.chou@linux.dev>
+
+description: |
+  The RP1 ADC is a five input successive-approximation ADC with 12-bit
+  resolution (ENOB 9.5-bit) at 500kSPS. It has four external inputs
+  and one internal temperature sensor.
+
+properties:
+  compatible:
+    const: raspberrypi,rp1-adc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  dmas:
+    maxItems: 1
+
+  dma-names:
+    items:
+      - const: rx
+
+  vref-supply:
+    description:
+      Reference voltage regulator 3.3V.
+
+  "#io-channel-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - vref-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/raspberrypi,rp1-clocks.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    adc@400c8000 {
+      compatible = "raspberrypi,rp1-adc";
+      reg = <0x400c8000 0x4000>;
+      interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&rp1_clocks RP1_CLK_ADC>;
+      vref-supply = <&vref_3v3>;
+      #io-channel-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 72156e5c1f1b..9b69ba3a6dde 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23457,6 +23457,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/raspberrypi,rp1-cfe.yaml
 F:	drivers/media/platform/raspberrypi/rp1-cfe/
 
+RASPBERRY PI RP1 ADC DRIVER
+M:	Stanimir Varbanov <svarbanov@suse.de>
+M:	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
+
 RASPBERRY PI RP1 PCI DRIVER
 M:	Andrea della Porta <andrea.porta@suse.com>
 S:	Maintained
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182153;
	b=KFoosLz0zEPzJb0t3bnY78WFLKo24bX51i8FeCMqMxyZ4vj1erhMva3UjH5BegpjjG8S
	 DFIuNhioNVvg5ValnU4ZR2bM+LlTiGV9Xehx7RX11zbLsptwDVrXnwSXMzcWmB8R0nS51
	 HAAK9UXFNyQWsRPtyLeaOeOl0ByofVuKIQcNO7PnQVuoHXt7nV/ucNHtOmw0ZjthSM+jz
	 7XZy8gHFdmUhOJ17haS3vJIapq62zQksd3DFCTELHP6r85odQPu5MGrV09NVgWVm6pvDu
	 Pn6ufR51cbsgBR0HScVLs5nSaisYMzT2ZkzTKOXil0wXqjguTiAa8RFWWvgJmrJaJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182153;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HWWOlWdOf8hbIPGNSd0wm81wIQjSCIHMwLpRB0Q3pDA=;
	b=L/TIxr3LJJcEx+o/EOpfBBXE1tg7eIZnKJAZttOnA+ETFRVauUDnAjHccCXX9Ihg3w7A
	 EuNvZxQsBALhh9Olt3D0U7l361kDty0ZH4KXV8iXFlxfy4FhCeNPO5fHgf+zVYYLeszJX
	 p2/AkUqJvOHRiGcOYVsxCGRiiWaylgnx6tjZP5/deRFIy8vbt4iIKC5X2sqy4RhPJE/m6
	 DS9HU3kL+AsJ63Ig/lneQPcM/GGe97WsQ4vekTLp+dGP2zuk7gJhNIkiRv9qYSgjLdUUK
	 dPwbui8MhEzWnB3fWGRhrntb+dm7GzXiC+Lq9lvOEK3Q+jk4ivaiAUCtlj8FM3x84aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=USKUVGXY;
	arc=none smtp.remote-ip=95.215.58.180
Received: from mta1.migadu.com (out-180.mta1.migadu.com [95.215.58.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B141606A33A
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 17:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B141606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=USKUVGXY
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y46gpetrACjbiBb8S7+rAAC37XQx0M5lRpPdV74LQAY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797182145; v=1; x=1797786945;
 b=USKUVGXYRYjscE/ypK7nUcHttNkHHIl7RLz7Uv1plQmZDQ02ICVuo+0jYUTdeaQF5o2aWSKB
 fNRq0CCwU9JZxElWOnBD9xggXdRlpMaO4CnbtTmzwduNh2pOeVrhcYDExb/8CaZKUvIzeBvQ2cb
 S9Hpi15WsLn+Nomms23vITOA=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1b1981856d1da904;
	Sun, 13 Dec 2026 17:15:44 +0000
X-Mizu-Trace-ID: 1b1981856d1da904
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
Subject: [PATCH v2 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Date: Mon, 14 Dec 2026 01:14:34 +0800
Message-ID: <20261213171445.85910-2-cheng-yang.chou@linux.dev>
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
 .../bindings/hwmon/raspberrypi,rp1-adc.yaml   | 65 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml

diff --git a/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
new file mode 100644
index 000000000000..6756226c97ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
@@ -0,0 +1,65 @@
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
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    adc@400c8000 {
+      compatible = "raspberrypi,rp1-adc";
+      reg = <0x400c8000 0x4000>;
+      interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&rp1_clocks 30>;
+      vref-supply = <&rp1_vdd_3v3>;
+      #io-channel-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ffbaf454866b..be47745c7f22 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23461,6 +23461,13 @@ S:	Maintained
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


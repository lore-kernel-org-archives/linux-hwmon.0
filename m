Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457971;
	b=hdRrB2vz7JzpJZS5tc6NI+5KUzXaozxRn8+3wz5sqZRuvxWkRsYbhGwkmFz4KQ4yrT9A
	 dOHUpI+Oa12E5ON/N70b6TR+zoQHA71g0AohtceLXqG0MKheTK/MzmZMQd+wdym72x1a7
	 JIYGPTPqJ5o6YkkikJLlS9Jk0wPqFvHOwdIx+YKfb4Z/BV8ikWRtd+8J5lK2XEluAbpVE
	 Z8OKBodfF0Rm1msGTNkRsGSrKUVspmp8xcmcot7z2Bt2AyP2vd/d1LtWR3Gvdtbd3X8Hb
	 bwfSZanr1cazwI/ydundU0Ngggiy37tPt/mfSqsmZAR+WeSq4efTv/++jhQl/kwSXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
	b=pza0PG4xhCSRQ6ZfbHccsrxts5ABLz4REKgOzdN5whspHwPIPBtqC31AMZ5m1bZjkFW4
	 RNbzm5Eupw1RpmG+l+CtcC1PLAnRIpIIaowqYhSmBLDY39TcaXu8Xev4t6c77P5H+MfBD
	 hbS9jAL1m/GIgwYcl3QKea0WYn7ST552InQ+YxGgaX+99T/Kzzpanv8NdylDk0qJW7APM
	 y2APZl4YdVshY20pF5bxZ+LEgfjSHuKhW0sQETrDZ7brb0W9heiQpUqwCODHWtYLTMyAQ
	 Jx/2C4uwNFrRD8WZy1ABuB99Lgk8pX8rG3DQXOr69xEVvuFXdVVq/IIlbAh28NSojMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADE8606A69B
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADE8606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f046b0adc0so434585ad.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457969; x=1798062769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=pwBSoKCrQlMpx5GSaTn2r4YF0aTTuJU4IRseYxRk+6izGarme2Fx4IVCJxWv1A4PGR
         Tq5/SCmbzgf+nuG9KQsSEsueSXDQdpW+il50uBKAVovVx/68goj7QN/3zeDdf2fE4gTz
         G8BnNoU5oLV+f/VAX4LQ2PBjkvReEJ8snzGWg+jsuP84vyt5XUwYnjmMBJZLVvJ6ogHv
         Tooyj/iRfr5CH7a8w4V6MQNfyx+I/36iq7KrqUhDJXUX0kBinRrRunmSO/Qtp6rbrAu7
         VwCjD2vYpigCJ4/ipy/laFz2zMaKHnjmrTKpeDMUFPNKsvhUQ+2M2GknEBTNlwadx8aW
         jyNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457969; x=1798062769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=jlpFT397r/zyxtMR1pfCfZjHA4mc5iLSZ/EIcrHmcCvXnv1LnMlWilVEr10OEPVLtI
         mDk4yPMIs1BnmzOZhFRzPat4hlppmB5xbPPPM24K79lu9WqQMQYQ1CVuFG1+T2RyS0gg
         +TPPGDr6vrcv1yGMom7yHng3Tmf9zIhyRF9opoNSstiPZHbWChKUXKgcW0uoHipv7tUW
         cPfg533/gJppDb5JUmeMHO9Wu2/e/TmzaQ0m0tNrBoID/S76OuL0PlWJ9nCgMzDSTLkv
         itUzmwoCGUsFy2+I8p+ZFbZpmLlszZoio5Lx8AZbYPGkgyrTPFM5sPWSYQFDwwoeLbiH
         iKPw==
X-Forwarded-Encrypted: i=1; AL+hErFn7rcjv2253JCxahPLNFF0T30S8PY/zDzFzZiL+hoVfRWztIkZfnGz1IG/SAD5pOsfhqci2ZdZRTpJXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbXB++SxFNDLVuwlbq9CbW2tvbMpveZEAMeZB4RgP68v+qtEpA
	04r0/y55SmAwM8xxGq1Ouoq4JQMOmemZqEuDyPqSUy+oNSClV68U16Bh
X-Gm-Gg: AZFdTZcH01bvyhSf6jMmWykEzc58JTqPG5bXuB22Rpqe5FN0Xp0g2Z8PAGtR0kOKhMM
	SBjvhiJiUlE0/OaFciCJUS2+y3SppUmKJIo+Pfpd2tNH/hj2lOPl1t6fzYRa+xZuZbb7w+zKfqT
	0nA40vPwuh2A654r2Yqm4BDJY0cbbJ9uZH1wYStCEB0mtiILVGAeR4ngWZYuWst6scXzcHvuK1f
	dUvlTetf/f02jWslGQ3WINIf1pPaARECuVNkzkR1xJN9sAhx1ItQrHejg0E2mYFcSNwQM5hUT+S
	bA3YDIxITW3g5O7ZRLIOoT1ckX/PmSRoBVG8dyTrr1g6C+NPdplKAIrql9Zot1I3dELb4bzISA3
	3Vq/0JnKWzTA58f5N80ffEjJ2aTtsTLaO0Ub5AwsiGWPpHaxW5pzL3NA539r/tUK+z4QmzKKBwk
	Q5D84ZUBxqVss0NRaSw/XTlJ0XGVBoerA+7K+Hlb8NJOTmHoBKpK9RCarPAcs1uywgQKp/T5Ylx
	J031N+Rm0mzZK06kcW56OxE/w4xO/+XtgPvMEFA9Vear0lD1HWoNlzWTDIGS4pRzvGgDTXvHK+k
	UcBjlfZeUJ2znSrA3+rAAIvqJYpHGBfs7+SWuwegijf59u7fJr7IgWvTmPswlwMzP0hXz7/rO6k
	0zE/sjm/lz2p2oVyEtniZwcdIYIXRaWZtwUjtIOctcHX8wQSOTP9O9Y+2N7MsQD/xBZcQlZoAoZ
	m14WDNl5Bf
X-Received: by 2002:a17:903:41c8:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f545d6b3f4mr583505ad.10.1797457968940;
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
Date: Thu, 17 Dec 2026 03:22:32 +0530
Message-ID: <20261216215233.1962-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261216215233.1962-1-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 (Snapdragon X2) has an embedded controller on I2C
at address 0x76. It runs the fan and the keyboard backlight, reports the
fan speed and its thermistor temperatures, and signals hotkeys and
backlight changes on an interrupt line.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml

diff --git a/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
new file mode 100644
index 0000000000..c87a378126
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HP OmniBook 5 16 Embedded Controller
+
+maintainers:
+  - Rahul Pon <theflyingrahul@gmail.com>
+
+description:
+  The embedded controller of the HP OmniBook 5 16 (Snapdragon X2), on an
+  I2C bus. It runs the fan and the keyboard backlight and reports the fan
+  speed and its thermistor temperatures. Its four thermistors can serve
+  as thermal sensors, indexed 0 to 3.
+
+properties:
+  compatible:
+    const: hp,omnibook-5-16-bf1xxx-ec
+
+  reg:
+    const: 0x76
+
+  interrupts:
+    description: The EC's event line, signalling hotkeys and backlight changes.
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@76 {
+            compatible = "hp,omnibook-5-16-bf1xxx-ec";
+            reg = <0x76>;
+            interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+            #thermal-sensor-cells = <1>;
+        };
+    };
+...
-- 
2.53.0


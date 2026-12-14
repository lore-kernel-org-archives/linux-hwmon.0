Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259285;
	b=sqf6KPAu0n2SJoQcHAJ6EuTz4FztNDGntt+brIpv9gokgOEkUpdaM2Ca89niavo7/B+1
	 GK7xvwTl0cbc2EiIPyKm9YrNWilwre3niTvE4+pnZ5nbsZnMS5h3E86M9cKSmnPCkqZ/D
	 JNBKbzi77QWx8VjggRtNdhfhQNqvGTG3SVMghSD6C0WG0vkAJQof5W5YE7tY4FUUfhLOL
	 FZkH0lUAd6IR+2il+uXnb86HGfxiGQDKd5EQzVQY7y15L/Uh6E+X4DpF+u7D0SVGJn7y3
	 bbvKZJBoGzdF3G3e2J5R2QSxbksz1ZTyUGdl8a1/Sd42Jr2Auxlj56/pJWn0ZNjZZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dpEVR71i0SzQg2t1NFKxE+p3yY7EspwK72HYjBee/g0=;
	b=Lijs1di/TT+D5BrnE+qMpn3tULzwRq80w+hyoZxaBqTV3C+zSJPI6CAr+144GTAoRD98
	 6I2edhoIxiHtk1ZJfzWolRqZh+Mm0oDfFs045PEBz5PqbfxwIhmKB4yWkPNIh6pFWnu2m
	 D+sHg9PCx3vkWWO5hwnmrESdP0l6ORegO4WNVDsJVQj4K0F9QQoXKCbSNK5L+mkb2Y0jF
	 OdusF3Vn+kzFw8ckd2QTryqLr0xB7iweYshq78ASE73aaL4Mj3W1lEVFYb47m0CEz+fSr
	 DafEmrXuC3KdEPlw8+3LOv1z/81nJ/aadQfnHqt5VHtzX0L277CznoUpmds0q4nk0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CNy+gC6s;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24EA606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24EA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CNy+gC6s
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a32576da88so2125892f8f.3
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 06:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259283; x=1797864083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpEVR71i0SzQg2t1NFKxE+p3yY7EspwK72HYjBee/g0=;
        b=CNy+gC6s70zlv5UwU5ji62L+a6FyTSo46SLtB6shCH2532E8537pL19bQhjGwtMEie
         OeDp+MsuzadJNwXlB++Ho8E37Uo1qJbR5tDGd+8AE54JIbRqspvjIqDYagJ7prem2ejz
         HzFSEIb+23yZVDyub1NBubEs4ojyPh9cSE2YVduz2xVKG8HDdtegGtG5S2wZ41lgAJsv
         d3soggw++E3DnWXDZl8LWtytaa5//LfYpRW1D1Y9dp7it+b5aGqDZxHy36oMVW5eB9Fd
         /jymi/5UZRGdTB8zQC+a4V2eVb+SYL6OsdHAxuMCemUX7UwVeDCgXUEfMwSVru8s/GAn
         /FgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259283; x=1797864083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpEVR71i0SzQg2t1NFKxE+p3yY7EspwK72HYjBee/g0=;
        b=I0pG8Msr6r2Wxccx6/j5QE2LCJEhhq/8/RrF2Xz6TEY0MlgSItwiXjvS+2tPkwsUTc
         LdbTiO1xQeHYpQZ+pUwqeCVusT1QWdfI4IKMUzjHTqZQVhwUKWYtgaXZL3QEVZ3nvah8
         XfU0xyo0+R+YqstMYGbMe5KIyUvf7vngnEMsKAVnMIxJZThRGBS0jrxcglTeCSHHGaqa
         HjABYmwJzHEIcE9jmMnjlLsd/y953LCJ+MZl6PvkxJ8DFgiK02X5Z2CD9M9wUk0Zqg+P
         +Hgr49X4JxjlDNUn0AhWhJavLj7O2qy4fgOmFHlcIrrraSh0nC2LNt9LKxrcrGKX3MNe
         dHnA==
X-Gm-Message-State: AB4q+uGNS6cBodohNHSYryTIPzh+tYBd44+FhL039W6wczTkBw/eHj/c
	SHoLXhtvxe7YbpXvJYBL61qu5se4r/bQQ9vVuXMB7Unbxwh1tcrx+LbfBU96SU92oUE=
X-Gm-Gg: AZFdTZcM/MKt0XOCL+vI9SHLtM2Gdn9xmlQ7fyZ0i3IVB9KSvHEKTfjmz+HBwsSIexg
	1CnmW/+VywQKV98mP6+pnLtVOwgzjoekHsnFEzx7IaF86YVUeHxizYqrw1ffTJFeItVVxEntLME
	+A7X6U3JfzVWXCxUwswPlX3sPNDGyPxap9PWHaA/sYlAxwlH9JXTo/EkKvCq1Vsctq/3a/JN2bk
	Sd5Cr1eEEcYVVlMSpCB4NnI3IyzgZ6GeCmn2zHJUmg/MPlvCYnjalzNTH67rzpev1C4N0Bna/qp
	9H6BNGCOjv80iDrfOjNwrfV9IHqhJ6+IS28UraLzRpUVgASVNWXcr1dzFQX6TTN8SL+zoraesMx
	ZO5UCwfo7PGfoqLZhov+Bb8GF52e+VjxN1rK0wGTH0P/kIkvzXF5Mlkl9NpmRtGheAyb5RkP2XG
	7QzBGcBC3TcN90bF4EsOC4j0zLOM7QxBQr9d1HRQPTu/NWlE5dH/b71eP6JcLtR82ayWoGBPazI
	ienO5+TMPoKMAcNGAnGOz6DXKODxHfoWjd5YgmFabvsq07Of6oxQyvzpeHqx1yJOb9AmFyHdxSE
	o5xKdwZswt6RRybn45ul3At8BcihjJA4dhq33YI/hF7VUdvUapjZJ1kbmV6yVJLiAHToaZnye0e
	NrKPmgOA0NTrdAIC3zY8erSsTCR+KAk1Q5nYfOA==
X-Received: by 2002:a05:6000:1869:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e557100690mr11234922f8f.6.1797259283385;
        Mon, 14 Dec 2026 06:41:23 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:22 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:00 +0100
Subject: [PATCH 05/10] dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and
 LM5066H2
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lm5066h-support-v1-5-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=3906;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=dRE1v9Wh0Ys7wQHM1hk+prmK9Z1SfezxSzLgir1+IRs=;
 b=81r08KAwWqfdI3M9HjaYNbrizEFIFoebk61w4F4zOe6dXsw65VZ30XrzQsvOWJqKxLCXpde96
 EipPieh9/7LByA7yaRPThPCgYvGVYChx47cd8J8zQacpA8xyTOyigxN
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The LM5066H1 and LM5066H2 are hot-swap controllers of the same family,
with a single respectively a dual gate drive. Both are identical from a
PMBus point of view.

They offer eight current limit thresholds instead of the two of the
older parts, spread over the DEVICE_SETUP1 and DEVICE_SETUP2 registers,
so the 'ti,current-range' enumeration can not describe them. Add a
'ti,current-limit-microvolt' property for those, and a
'ti,adc-full-scale-ratio' property for the current sense ADC range,
which selects the conversion coefficients as well.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 .../bindings/hwmon/pmbus/ti,lm25066.yaml           | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
index 30e17bca5614..8b88e0bf2885 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
@@ -15,7 +15,12 @@ description: |
   controllers or eFuses in various contexts) are PMBus devices that
   offer temperature, current, voltage, and power monitoring.
 
+  The LM5066H1 and LM5066H2 are the single and the dual gate drive
+  variant of the same die. They are otherwise identical from a PMBus
+  point of view.
+
   Datasheet: https://www.ti.com/lit/ds/symlink/lm25066.pdf
+  Datasheet: https://www.ti.com/lit/ds/symlink/lm5066h.pdf
 
 properties:
   compatible:
@@ -25,6 +30,8 @@ properties:
       - ti,lm5064
       - ti,lm5066
       - ti,lm5066i
+      - ti,lm5066h1
+      - ti,lm5066h2
 
   reg:
     maxItems: 1
@@ -67,6 +74,30 @@ properties:
       - low
       - high
 
+  ti,current-limit-microvolt:
+    description: |
+      Current limit threshold voltage across the sense resistor, for chips
+      which offer more than the two settings of 'ti,current-range'. When
+      present, this property overrides the hardware setting of the physical
+      CL pin by configuring the DEVICE_SETUP1 and DEVICE_SETUP2 registers.
+
+      The threshold also selects the conversion coefficients used for the
+      current and power telemetry. The CL pin state can not be read back, so
+      when this property is absent the default state of the CL pin (tied to
+      GND or left open) is assumed, which selects 50 mV on the LM5066Hx.
+    enum: [10000, 12500, 15000, 17500, 20000, 22500, 25000, 50000]
+
+  ti,adc-full-scale-ratio:
+    description: |
+      Ratio between the full scale range of the current sense ADC and the
+      current limit threshold voltage. The wider range trades resolution
+      for the ability to measure currents beyond the current limit. It
+      selects the conversion coefficients used for the current and power
+      telemetry as well.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [1, 2]
+    default: 1
+
 required:
   - compatible
   - reg
@@ -81,6 +112,20 @@ allOf:
     then:
       properties:
         ti,current-range: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - ti,lm5066h1
+              - ti,lm5066h2
+    then:
+      properties:
+        ti,current-range: false
+    else:
+      properties:
+        ti,current-limit-microvolt: false
+        ti,adc-full-scale-ratio: false
 
 unevaluatedProperties: false
 
@@ -95,4 +140,12 @@ examples:
             reg = <0x40>;
             shunt-resistor-micro-ohms = <675>;
         };
+
+        pmic@41 {
+            compatible = "ti,lm5066h1";
+            reg = <0x41>;
+            shunt-resistor-micro-ohms = <500>;
+            ti,current-limit-microvolt = <20000>;
+            ti,adc-full-scale-ratio = <2>;
+        };
     };

-- 
2.43.0


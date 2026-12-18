Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589341;
	b=Hlaxomced7DhHQPjZ1Y7jiCl/xQRpDtQeOC9qdQvagHh+j+lA//7ypbZbY+9lueUNfj7
	 71uiWnIhgLdXBWz5ldCNpiU9wjzS/mGoaHa7ix0B5Gv2kPgLsLsWOZdiiYzu5rxJzWJ8i
	 QSHT6dWqTzcycqetTrdwFaf8Jplicqv/A3PJi72G9ruGHTCTFy56/zodiYY8KH4zbdcza
	 N75oojsD9/PCMDIM46/k4eWBkpNRR9zmFjxVM5j6ovwx7xu2RdAVSohigG4I9CGXwU+/q
	 80gl2mixDRPCsiBULAITepTymOsuoCbJvbaayqQKDhuI9sfJYEN7qHw939SUiG46rJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589341;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aGJmm2VB7Xtr4pb8ADuhgaFfEtFnEt0uDou770VHtT8=;
	b=fOGvZD5NF4D13ip/GSL+8W5WX/TUrCRbi32OsDSkU4AcEYCGu9nysW/SB7UaN/3wsEru
	 h3cE1P0JCYVXv9l4ydpJelPLdTK17HtQVpTefdf0WUC+FTLL2rWU9FbsST3D+aeqN4ulu
	 UDh8dvoe37Fx8F/nGUuV/Cd4KAKhiISjnHOmdvsgxMPYemSu4VoWd14/COrhn6CGLpbGF
	 5AgntKUzU6bDmIvS8WA5UoB1jGsChB9PolgRuIu6UAFS/KMuNginFrnw4Bfrk+58qCcCI
	 nQqgxD/gl4L6PhLHXaql6AcExvRkF+Meegdx7BS1drCKCwVh4oSR/w4sS+eUCboQXSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iNp/JJXG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB9A606A334;
	Fri, 18 Dec 2026 10:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNp/JJXG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589340;
	b=ZnO2I1fTe1IBwmea3vObG4NxRof+o9mdFyzOlhbynZwHnzpGVXkxARoIRmrl9RN5Xyb1
	 CquWodnRD9Vz9OsOR7xOqiLTCVMOnO9TwbCNyjjP4tcxUE5hT15M91cWiHNoaxqZYhmIq
	 QGpZlgQ9xwAEJobTTI1igbr7r/o+hwHZR3a8JdOhjtGFcrBL/7FCsfAkH9U0ZoBF2jf7I
	 AzWcW6T9pxNL7SD80ojURdYXCspfQs5gLWRfsyNCGBKiJXWrDcOgDabq2VrhJjcugwNN+
	 afGzPBdgKemlmW7Ok12jpjsL/gGHr57aK7hCernbVH8fkQIIBY5Ffc35l2DVUz5/OLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589340;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aGJmm2VB7Xtr4pb8ADuhgaFfEtFnEt0uDou770VHtT8=;
	b=GO20b2Mab3rpfOdv1F5pISa+t+vh9sB66HjAY6WDLkkP28Bwr+w4abwTlqsXR/3IWhWl
	 vClzX1bx5jCUGVK1fDxcD26x8d7NUpLp6rZkNvH1s6Re/IMWvQadJUojlN2ZcK5HNsSjd
	 QsLYQbV2HESgR0GqntPbnl27VlgJ3MVWTP1IgV4th52RH8jmp7QWOd2Y109JaTv6AlKKW
	 qs4j6X3HBuGJeGzchybh7p7X++5m9ZxUlDl6SY0K2ckXGSMKqzzULxKRlRHOGewxFWwSi
	 T4lN1TUNvo4jNfz2SXtYGLTJ/M9zwWAE2o2SbPRBYExXLZNOeyTaXpSN7kLziyN28Iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20F631F000DA;
	Fri, 18 Dec 2026 10:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589340;
	bh=aGJmm2VB7Xtr4pb8ADuhgaFfEtFnEt0uDou770VHtT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iNp/JJXG8K0dBrlAwTcFNe7wCJrWBh1oYEy4gDgCHST5BwJwfXY+Yo5AryPS7O13m
	 ASzN7WNi6+/kjsmOoSvR3cchXxJbq7uDCTmkGds7W5SPhke6/64ue8K8H2gq7Q/R7w
	 clbCX/3b6lc+O63jhwH6WbnflDI039ct4kXXYiEC/NWu05aXgYr1h52TCrawwmbs7k
	 Ihg400WS7AWRuQ9t+XFMhdFeBGxZkybdpDu5tJpUvAWUVK+Fde6A3tVA0EjK5MSaAq
	 FkycqyX722MRGV6V9YuUDSM0Nyzb1KOC5kV0NxOaSNys60bbwmssn3Hnb+1b5l1IaC
	 KejRY13iGI1NA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5A8855238;
	Fri, 18 Dec 2026 10:22:19 +0000 (UTC)
From: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 11:22:03 +0100
Subject: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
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
Message-Id: <20261218-max17135-v3-1-812e15abee9d@gmail.com>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
In-Reply-To: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
To: Michiel van Beers <michielvanbeers@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589338; l=6283;
 i=michielvanbeers@gmail.com; s=20261107; h=from:subject:message-id;
 bh=+xBlm3kQB9gOUlT5oBJRBPa/esmeuvXDPU63sQxRy0o=;
 b=vT3pQq4LJhP5G+WWErnv22zNL0I7nqtwWWW5bF3k0fyp9eoYobUNgDOsdArNbnlbd+TNlaJK1
 yudnSNveJKsBdo4WyTn/13PC66nDZeOLe9xMuFlbqORGnAYNvbj3CY5
X-Developer-Key: i=michielvanbeers@gmail.com; a=ed25519;
 pk=C+lOje7u3+2x3o2NLMXrwz2veP2++eXfIi9MtYsUo4k=
X-Endpoint-Received: by B4 Relay for michielvanbeers@gmail.com/20261107
 with auth_id=1444
X-Original-From: Michiel van Beers <michielvanbeers@gmail.com>
Reply-To: michielvanbeers@gmail.com
Content-Transfer-Encoding: 7bit

From: Michiel van Beers <michielvanbeers@gmail.com>

The MAX17135 is a power management IC for E-paper displays. It provides
the source and gate driver rails, a VCOM amplifier with a non-volatile
preset and a temperature sensor.

Describe the whole chip, including the pins and settings that a first
driver does not use yet.

Signed-off-by: Michiel van Beers <michielvanbeers@gmail.com>
---
 .../bindings/regulator/maxim,max17135.yaml         | 173 +++++++++++++++++++++
 1 file changed, 173 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
new file mode 100644
index 000000000000..b6f29ea77b01
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
@@ -0,0 +1,173 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/maxim,max17135.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Maxim MAX17135 Power Management IC for E-Paper Displays
+
+maintainers:
+  - Michiel van Beers <michielvanbeers@gmail.com>
+
+description: |
+  The MAX17135 powers an electrophoretic (E-paper) display. It provides the
+  source driver rails POS and NEG (+15 V and -15 V), the gate driver rails
+  GVDD and GVEE, a VCOM amplifier with a non-volatile preset, and a
+  temperature sensor with an internal and an external diode channel.
+
+  POS, NEG, GVDD and GVEE are sequenced together and are described as one
+  regulator, vposneg. VCOM is a second regulator supplied by the first.
+
+  Datasheet:
+  https://www.analog.com/media/en/technical-documentation/data-sheets/MAX17135.pdf
+
+properties:
+  compatible:
+    const: maxim,max17135
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description:
+      EN pin. Starts the power-up sequence of the display rails. If absent,
+      the rails are switched through the Enable register and the pin must be
+      low or unconnected.
+    maxItems: 1
+
+  vcom-ctrl-gpios:
+    description:
+      CEN pin. Enables the VCOM output. If absent, VCOM is switched through
+      the Enable register and the pin must be low or unconnected.
+    maxItems: 1
+
+  pwr-good-gpios:
+    description:
+      POK pin. High when all display rails are in regulation.
+    maxItems: 1
+
+  interrupts:
+    description:
+      FLT pin. Open drain, low while a fault is latched.
+    maxItems: 1
+
+  vin-supply:
+    description:
+      Supply of the IN pin, the power input of the chip (2.7 V to 5.5 V).
+
+  vinn-supply:
+    description:
+      Supply of the INN pin, the power input of the inverting converter
+      (2.7 V to 5.5 V).
+
+  vdd-supply:
+    description:
+      Supply of the VDD pin, the logic and I2C supply (1.6 V to 5.5 V).
+
+  maxim,power-up-delays-ms:
+    description:
+      Delays of the power-up sequence. Each one runs from the moment the
+      internal converters have started. If absent, the values preset in the
+      non-volatile memory are used.
+    items:
+      - description: t1, the delay before GVEE starts
+        maximum: 255
+      - description: t2, the delay before NEG starts
+        maximum: 255
+      - description: t3, the delay before POS starts
+        maximum: 255
+      - description: t4, the delay before GVDD starts
+        maximum: 255
+
+  maxim,power-down-delays-ms:
+    description:
+      Delays of the power-down sequence. Each one runs from the moment the
+      rails are switched off. If absent, the values preset in the
+      non-volatile memory are used.
+    items:
+      - description: t5, the delay before GVDD is discharged
+        maximum: 255
+      - description: t6, the delay before POS is discharged
+        maximum: 255
+      - description: t7, the delay before NEG is discharged
+        maximum: 255
+      - description: t8, the delay before GVEE is discharged
+        maximum: 255
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      vposneg:
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+        description:
+          The display rails POS, NEG, GVDD and GVEE.
+
+      vcom:
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+        description:
+          The VCOM output. The voltage is negative; it is given as a
+          positive magnitude from 500000 to 3050000 microvolts. If no
+          voltage is given, the value preset in the non-volatile memory is
+          used.
+
+        properties:
+          vposneg-supply:
+            description:
+              The vposneg regulator of this chip.
+
+        required:
+          - vposneg-supply
+
+required:
+  - compatible
+  - reg
+  - pwr-good-gpios
+  - vin-supply
+  - vinn-supply
+  - vdd-supply
+  - regulators
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pmic@48 {
+            compatible = "maxim,max17135";
+            reg = <0x48>;
+            pwr-good-gpios = <&gpio2 7 GPIO_ACTIVE_HIGH>;
+            enable-gpios = <&gpio2 8 GPIO_ACTIVE_HIGH>;
+            vcom-ctrl-gpios = <&gpio2 9 GPIO_ACTIVE_HIGH>;
+            interrupts-extended = <&gpio2 0 IRQ_TYPE_LEVEL_LOW>;
+            vin-supply = <&reg_epd_3v3>;
+            vinn-supply = <&reg_epd_3v3>;
+            vdd-supply = <&reg_1v8>;
+            maxim,power-up-delays-ms = <30 60 90 120>;
+            maxim,power-down-delays-ms = <30 60 90 120>;
+
+            regulators {
+                epd_vposneg: vposneg {
+                    regulator-name = "epd-vposneg";
+                };
+
+                vcom {
+                    regulator-name = "epd-vcom";
+                    regulator-min-microvolt = <1250000>;
+                    regulator-max-microvolt = <1250000>;
+                    vposneg-supply = <&epd_vposneg>;
+                };
+            };
+        };
+    };

-- 
2.43.0



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834271;
	b=P8R/TEGiu11/zBv9U439m2mrcCplvhOl4qKHGD3dLZN/qI0XNDbciUsaFnwj4Sil7Znq
	 K/cqs+d7Ij0pgzwAU/R2ve2pNhNnmDv/SKWBhyBYr6aFDv1lo7VwI5U5WtDcQm6mYeDMw
	 kOiT27wJe9vP+D1swecm9l17khAnl58txcyZQ1UctI2Hrs5+kZGPfzXXbbKL2wNzr0CZp
	 2NEOH6pGmaEyF3LEWvUGGriZTf00LPzvkjIN7TVOJXZS7AUjHoaoEMyXFYWn0RW6btd/v
	 csWhbqR/xzeH3LybLcKP259h8WtutwjdwRbKp6gi2SnaPkiaZZMEs93yEG72si30BAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834271;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7cz5ENvjjR66THR/oA6RE+gBD4+mKuPqHO40VXurrq8=;
	b=YuwWzQf3S5KxWzl1tHdPSpXOH2DPwpkinqXFfjNWMz1A89+9VJjXiApxf5Oel9YORjga
	 5U/hkHvD4yalfElIbB5umCFMvTANVytaTn8YBDvelDKNSDBN3/d2MtRIvpUHRqiNkPMIR
	 0wX39DDHRdETQ6SQc7FyUDAQpxqsk3UbtTRAWVmkg/fUJCiT4ogm2rDiDzZ+6j1mMfoOx
	 IPc2Fo5GG9Pk8BsSEPS19BLYA66v7VvFxcdcngibBrM6DPod8yKQPTHIElkOWPuzmcNfu
	 pxek1bhtobPh07W3SOKPDuJKYDhElKdckhYIVncPCaNBm3FxB8q7fHkFkOdVZ8w4Lsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgmqQ9Gj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270B2606A335;
	Wed,  9 Dec 2026 16:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgmqQ9Gj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834271;
	b=Rg1Ql8dDqJLZ+iiVKHivKyN3hgCF+hIwYXc6s2/9XDFr8n4sPJP2IhDMg/e6Qca90Jya
	 /NmPFZ+UHss6gCz6YgE54ijYMKIhrAy/lyYT2+Vz8zhSiHAxCKX/x7IEQlTDDyj7dGSNG
	 2wzG/nN8o7uNWvOqNsIwnE+2ZYYbTmSGCSUaMT92ETBUVHAQVeoTA0RFcn044THO+iAwp
	 goPJrggCeQpKrNlkHpSMuat5+v8Y6jnjz9DbFwsooldQVGAaQhTIm6DrHu7fSUJ+J9R7/
	 mJw9V2GYErGpYCFo5nyIts+dyWTO23H6FbZv+d2mCu7TfbCVPWCKJWG8ryax6NFOzCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834271;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7cz5ENvjjR66THR/oA6RE+gBD4+mKuPqHO40VXurrq8=;
	b=Do4O6/AiGNcd37qyq5wAcThQFQZ7t6jI0yHpomfnD0HP7C6EFPp5q+aUYnJxiXwibute
	 Rf3Lj/GT+u5tfwa9Qw5sJ71+h/e5MT6dkRhvnxy/G+VQC3BoXE5m7Ew30WvycYOT7Kcak
	 LwY+gK+nrvT0WJsShYH76NgrphNtgrRETQvYp1VG+xOVfsAU4/pw8cfiaPUaWYzmcKDpD
	 hLJkcEwFu8LZQUBh/7j+vYdXuUvIymmuUquilEoswlsC3fKh+Tk/WkRhBIEfk97M+AKnP
	 C48Jt50+7HXw3kUX28yWup4COoZc6jMA065Vw22GYUO1FPdm/NZY9LAifH1TLdiMTtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A50C1F00936;
	Wed,  9 Dec 2026 16:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834271;
	bh=7cz5ENvjjR66THR/oA6RE+gBD4+mKuPqHO40VXurrq8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FgmqQ9GjKPcJULKbiLv/43L1Jg9Zb+VDtgKofl+Bkw9ciBGBW8M/m2vaZaixDKfvK
	 aZmetFK2VO3mIkW4Pv004cQ1XjvLokrJTQs+R4h4xq8BbqfiLg/aCYeqODNd8GgBAs
	 XvxjWs/paFfSxO3bS3NN9anvEAOMylP8c8eD1r59WvsY2Kjc26+GpGRgRTQ6n8HOUX
	 gBBwsxk8nlnO7VmjfwXnWakWb+z7pPvTqe44UniIM0+5LzuClJ9UKEls/5/ioj9uzw
	 erLUePVSagNO9MM4jR7jZ/pAYEvdZz0qe+PFWEBLotO/jpnKcJxB2KZgDtQp3UrZxd
	 HCJmRoAu8j4WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DDD2251A31;
	Wed,  9 Dec 2026 16:37:49 +0000 (UTC)
From: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 17:36:32 +0100
Subject: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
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
Message-Id: <20261209-max17135-v2-1-83c7d4e04dba@gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
In-Reply-To: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834268; l=5531;
 i=michielvanbeers@gmail.com; s=20261107; h=from:subject:message-id;
 bh=oFJII7RLGGF2YhpAyQDu9/gXgxWarivocIFYD+IChgo=;
 b=wIajE+qZUxxU11ISQnQjGpPPf0K3zFP1Yhz0bcZAcEkFUHpnkJpWLBSBycOJE8CpG+ZNQApLn
 eJe0QBa+gsyCBI8CH2Ij9SHBOuH0FRNGy61i6JqiAJBEMWAgofIxEV+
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

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Michiel van Beers <michielvanbeers@gmail.com>
---
 .../bindings/regulator/maxim,max17135.yaml         | 155 +++++++++++++++++++++
 1 file changed, 155 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
new file mode 100644
index 000000000000..a4883827e58f
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
@@ -0,0 +1,155 @@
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
+      Supply of the IN and INN pins (2.7 V to 5.5 V).
+
+  vdd-supply:
+    description:
+      Supply of the VDD pin, the logic and I2C supply (1.6 V to 5.5 V).
+
+  maxim,power-up-delays-ms:
+    description:
+      Delays t1 to t4 of the power-up sequence, for GVEE, NEG, POS and GVDD
+      in that order. If absent, the values preset in the non-volatile memory
+      are used.
+    minItems: 4
+    maxItems: 4
+    items:
+      maximum: 255
+
+  maxim,power-down-delays-ms:
+    description:
+      Delays t5 to t8 of the power-down sequence, for GVDD, POS, NEG and
+      GVEE in that order. If absent, the values preset in the non-volatile
+      memory are used.
+    minItems: 4
+    maxItems: 4
+    items:
+      maximum: 255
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



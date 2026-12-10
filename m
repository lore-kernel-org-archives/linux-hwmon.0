Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905565;
	b=1aP8c7HgerJu8+nBC4ksP9LfZH8/mvnGvOTEKiV3miL121U55T3bQzQR5+MXnwaJma1b
	 At2MSzCFuMXLFJ1Qwyt0ujDRUuSUh14rC9FHo2a0gfGEg6Gl+9pjYk4agCER+v4/UdrHt
	 Qf8e9K+bhJB/7O0rWdnsT8rmSXJqL7t2jYVxrTeI+6JTi6Ygwxi7v5AXv9rXrbF+pSFSo
	 PRz+DA5ZcQUSjNck1UileNccexWPUY78JfApXFae35P/lx8aJudxa1MpxVxCUXq8g4Buo
	 XO27bvcBQ1NmcY1foW4odkKzVCkl+KXY+jPO/JqRhD+I38ezux8YFU2jGt5shuzmHGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905565;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iymJpLpmL8Y1pZHpvgzyHOkHoE3jhYUXfYAd8dHhEdw=;
	b=Ka7L9QXZG8W5t1Dl90IDmyFRibxt+foMHSKTqIFD/0CXr4K9PP7RyorXEFNPEwQmtXWQ
	 XRfvy4MAD/y6PYbLTE3bmkqbZ96GStUgv6xfJ6fIaw/GNMzfDT1joqOmhF+gsHDa6ojgC
	 aQiOrwTDVXJ73n5PCneqS1WUzjUff4Y5FbwzdQoa9av+v4wW7nAZERnbUIJAVYsj4C61Z
	 dbZASxDLhDfmdUrhlh1wd85LVhwd5+2g82LU/ThO1pjUcphb5vAk0ue+RyI8hdNpzCSUv
	 eECubqFDPt09aXN0yQ6NCPlYd4MrHD//FQnZLvN8ZNhEGf/Pv6T2h1xwdzJAkN9lRgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnm6sZQo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96285606A699;
	Thu, 10 Dec 2026 12:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnm6sZQo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796905565;
	b=KcSViM0OWBzyhvO1TiytGW9engquOOwUDtPvLz6MJxlCuwYVIwTeO7tFlfktdD8bh8bJ
	 BU0jXOFqCsiwmu3a+mGHlOATCRm8YRlqtM0pbismfhTpcRHwsg53xYXRdIFxh2gsl22TR
	 WyAS3wmZ455iwXQ24dQF67lmaOT0ou0lSCzC8r1obEkuqj8EXsERPBGVFh7tkvBivKwLl
	 bRXT+EZN7xdoh/PtMm3jHnp5TyM19facaBVrNhM38Hmae6sa0nSAfEH73SZhzeviPdp49
	 Ii/S8IDDn4CMtV/3YcZTFanhG1yNDwH0mhHekYSpfAaZiFtlO1VXkZfLXi7v3eYZ/NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905565;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iymJpLpmL8Y1pZHpvgzyHOkHoE3jhYUXfYAd8dHhEdw=;
	b=X941Vgw0uXE7uMSb3hirftIbeQfc54ERPE2kgzsik1w1KpDdqwrBN9QkPwhKlDUJcZs/
	 xbxIPTn0nOM5ID0TVAvwXhChtgMWxhM1HhEDJ5fQlade8X0P8Bm6AGCWrQ8e5aQZ2ohJz
	 T9hdX/j0meMFSEHlSK126eyS/GevkhOb+6f1zx+00VwAB4kWB6Ss5oFDB+65EeGO5PHjT
	 wbF7MKIjKpooiOS6UhtMH5lwR4ARzgf6EuVmqYC33GY7vwBqnXYE/bg7nKEszrnjm6X4B
	 kxkZbbyaxbAA3A4/T0rLKltw9fQW7DQ0UN3VMCR5AOsxVax0UFrO+98HhtGB1yDfpfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F8B71F00A17;
	Thu, 10 Dec 2026 12:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905565;
	bh=iymJpLpmL8Y1pZHpvgzyHOkHoE3jhYUXfYAd8dHhEdw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jnm6sZQoLykwh6KCq4GZzGDcB/v0ZNJcjI90oibPc7oOjZomPPF5QDavxvojAlGQ+
	 dHufS9EwWX5LKaEiz3xITy36mzZ2DGsLsrlA53G7co7AITCFteS8vAZYVsIQgZa9aM
	 cSNg0XFz+Q9bp2jnmNi6VAzxaYu01aFxmd/hFiChiZZsw3pG6FuSCKYWvortvi4NRm
	 c1TtdKUXHulki20MAz8NmgckyGX8tlaeajfEhzyjf3ZLHeOf2mbo3A6yWeAniumM+Z
	 0rbK4p2e7/D05ssj5xbKSqfTSFEg3m6M9/2NxrDaCkxIfaALgHNWWZnNxH2ETiRhbY
	 nPml11nLFw8Cg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FB8952026;
	Thu, 10 Dec 2026 12:26:04 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Thu, 10 Dec 2026 20:24:22 +0800
Subject: [PATCH 2/2] dt-bindings: hwmon: add NXP PCF8591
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
Message-Id: <20261210-hwmon-pcf8591-v1-v1-2-c68a0f3b769b@qq.com>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
In-Reply-To: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>, 
 linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905610; l=1438;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=Cl5bFF7ygoneXlXLak/GNv3O+GK+0r93fgiaVYgWZoI=;
 b=MYwBunWEK9iJpi7KAWPKPUJsDzCnOWmRUNX/Ro0Ix9qrXZayIV7ScxHgicS3BfTbngy9RnxAQ
 RQ1f0oDR9G3ALP9ykvqoakDvtQbCFVa4zKZ6PeHRnaldZAI2LjREltc
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Add a devicetree binding for the NXP PCF8591 8-bit A/D and D/A
converter, so that boards can instantiate the device from their
devicetree.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 .../devicetree/bindings/hwmon/nxp,pcf8591.yaml     | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml b/Documentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml
new file mode 100644
index 000000000000..b7bff64695fe
--- /dev/null
+++ b/Documentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/hwmon/nxp,pcf8591.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP PCF8591 8-bit A/D and D/A converter
+
+maintainers:
+  - Guenter Roeck <linux@roeck-us.net>
+
+description: |
+  The PCF8591 is an 8-bit A/D and D/A converter with four analog inputs
+  and one analog output, controlled over I2C.
+
+properties:
+  compatible:
+    const: nxp,pcf8591
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        adc@48 {
+            compatible = "nxp,pcf8591";
+            reg = <0x48>;
+        };
+    };

-- 
2.56.1



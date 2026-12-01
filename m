Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.130.44.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087626;
	b=Rj5rMiq/lI+YljgylBaCT5U71iz6Rtw3E8LPIMfT0leGfXY7YBlg3sTvl6p3DdVkxpCl
	 2knjVFAeVxqTF5sJ+BHESJD8wJ1hsshNS/Y+9utT97ZjwWVirkQEunHQTOtLA95V6jxWv
	 gjdJtlROr81nMrqfYI8flTSriB0TYzThnXEymrlTI6M9ej7CB696Yvhq9tC9f/GSxXa+3
	 1CtMfwVg5V/Zb4dMxAUxRc+AxADs+Zjpw2n62e168vQGuhpNMcttLuNWZoozvxfnrDOKq
	 8Pi6Bd1KOUYtTOUggyAyRKrumz6d5pOkJrdTdWJ7T5ADoy14uYlFWxBNGt37aOZSJMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087626;
	h=DMARC-Filter:X-MailGates:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Mhxk440LT2PxxKHKOMN2SJoT8kzVWFtF0KbYaITtHPI=;
	b=hiJGpUO4DLRC2eww4GVvLQuuTfi75iegTG098JlFj06/h1VLZx9s/+N7xrgNnLHZS9P3
	 Ezom1LSNVmBIwPjLscOPZWyCCoBy6+SUT24F7RvqZZVkVaS8lQv7rSBkrthMwAAAwWT7U
	 qigZhdhuOjgugZ5BRJ9PsAxcJ2vWsSxrBOx8zpLWXLpTSX3TZdWwp6qgkHtBKksGu8U8x
	 +OU4GnJzO05SPbibaxARC2lnV4Ps0DMfdJsAFluzqrJWTzKg089wwC6ifZdBdLKANqTtG
	 AT8wncuR3faIzsH6bWIagRHzP7k7QXkGiSdeJySqIPqhDHwmRW/uVYCbrv79EWclNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=richtek.com;
	spf=pass smtp.mailfrom=richtek.com;
	dkim=pass header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=vQ9AFoKh;
	arc=none smtp.remote-ip=220.130.44.152
Received: from mg.richtek.com (mg.richtek.com [220.130.44.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB38606A31A;
	Tue,  1 Dec 2026 01:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=richtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=richtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=vQ9AFoKh
X-MailGates: (SIP:2,PASS,NONE)(compute_score:DELIVER,40,3)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=richtek.com;
	s=richtek; t=1796087622;
	bh=Mhxk440LT2PxxKHKOMN2SJoT8kzVWFtF0KbYaITtHPI=; l=2216;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=vQ9AFoKhOxAG/+RurRkIOh2c1TvFjSzS3s3ydlekPdD8Z69gsKwn55Uj2khRpAKgj
	 8F5gYSbH3J976UAaiso9mdK96bwF4iQwHdwh/sa9AfTzIUeT9dD3Xzmjnkj5Dm2YKR
	 /zsMKMdDgVFYVglceDM0Dr4lDChw95ocWRW3IYpCe3Ti7oOzIz7KEjJK+XbgAZkBFx
	 KA9wc5McTuVtwQJXYHepdm1KyWP5d69OIeG8U1LDvoJHS9SSY72/VGuBDT+70RfasG
	 eLs408/BuZdjOh56k9VzbsWcdO6CWYHDGEKUNIXu7fvhkwClfz1S8W1+Z+fLbm1+Fl
	 YI5Z1i7uqk9tw==
Received: from 192.168.10.47
	by mg.richtek.com with MailGates ESMTPS Server V6.0(2325290:0:AUTH_RELAY)
	(envelope-from <cy_huang@richtek.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256); Tue, 01 Dec 2026 09:11:56 +0800 (CST)
Received: from ex4.rt.l (192.168.10.40) by ex6.rt.l (192.168.10.47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Tue, 1 Dec
 2026 09:11:56 +0800
Received: from ex6.rt.l (192.168.10.47) by ex4.rt.l (192.168.10.40) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.26; Tue, 1 Dec
 2026 09:11:55 +0800
Received: from git-send.richtek.com (192.168.10.154) by ex6.rt.l
 (192.168.10.45) with Microsoft SMTP Server id 15.2.2562.53 via Frontend
 Transport; Tue, 1 Dec 2026 09:11:55 +0800
From: <cy_huang@richtek.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
CC: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, Alexis Czezar Torreno
	<alexisczezar.torreno@analog.com>, Sanman Pradhan <psanman@juniper.net>,
	Ashish Yadav <ashish.yadav@infineon.com>, Matti Vaittinen
	<mazziesaccount@gmail.com>, Colin Huang <u8813345@gmail.com>, Vincent Jardin
	<vjardin@free.fr>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>, Ziming Zhu
	<ziming.zhu@silergycorp.com>, Carlos Jones Jr <carlosjr.jones@analog.com>,
	Wensheng Wang <wenswang@yeah.net>, Charles Hsu <hsu.yungteng@gmail.com>,
	Brian Chiang <chiang.brian@inventec.com>, ChiYuan Huang
	<cy_huang@richtek.com>, <oliver_tai@richtek.com>, <lucas_tsai@richtek.com>,
	<linux-hwmon@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 1/2] dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek RTQ2886B support
Date: Tue, 1 Dec 2026 09:11:51 +0800
Message-ID: <3232ef067b6d4dd6028fe47c1906031aa7e01dce.1796086906.git.cy_huang@richtek.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <cover.1796086905.git.cy_huang@richtek.com>
References: <cover.1796086905.git.cy_huang@richtek.com>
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
Content-Type: text/plain

From: ChiYuan Huang <cy_huang@richtek.com>

Add a Devicetree binding schema for the Richtek RTQ2886B PMBus
buck regulator.

The RTQ2880B and RTQ2882B are register-compatible derivatives of the
RTQ2886B and use "richtek,rtq2886b" as a fallback compatible string.

Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>
---
 .../hwmon/pmbus/richtek,rtq2886b.yaml         | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
new file mode 100644
index 000000000000..ff6638ebbdbc
--- /dev/null
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
@@ -0,0 +1,60 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/hwmon/pmbus/richtek,rtq2886b.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Richtek RTQ2886B PMBus Buck Regulator
+
+maintainers:
+  - ChiYuan Huang <cy_huang@richtek.com>
+
+description: |
+  The RTQ2886B is a single-output synchronous buck regulator with a
+  PMBus interface.
+
+  The RTQ2880B and RTQ2882B are register-compatible derivatives of the
+  RTQ2886B and are supported through the same driver. The primary
+  difference among these devices is their maximum load current
+  capability and they shall use "richtek,rtq2886b" as a fallback
+  compatible string.
+
+allOf:
+  - $ref: /schemas/regulator/regulator.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: richtek,rtq2886b
+
+      - items:
+          - enum:
+              - richtek,rtq2880b
+              - richtek,rtq2882b
+          - const: richtek,rtq2886b
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+        regulator@5e {
+            compatible = "richtek,rtq2882b", "richtek,rtq2886b";
+            reg = <0x5e>;
+            regulator-name = "vcore";
+            regulator-min-microvolt = <300000>;
+            regulator-max-microvolt = <5500000>;
+            regulator-boot-on;
+        };
+    };
+...
-- 
2.43.0


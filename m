Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.130.44.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007755;
	b=1ym5gg2yoO7B9Nm3ZH9tQ7LWdu8lwV6B5x2HK5NwbHQt6F3jkRTEx6d6FeoOvbzUDz5H
	 yBXS8au8zRPHco3hf/gbPJeIVW+lEBVn1+c6zkWgXksj8tuBbOdN+1+ifcdvKci43udwp
	 30gimj0Zx/5SUXWlIqvR/CxHpsfnIUnwQ3pxwMJG0TPcfYYZMOkhs+YKQrjoLuioZFUlA
	 XFJfIQcDA1/gi7oJDRl+EueHsV+lC1WJ5kEHsbC3MQyLquKtKD6+uSShs/UZ3iLFCjKte
	 YvNs4nru5l+tXxXWWXFs36IP5ozVTWyhNcsy9e9RVDYxziG6TXrE4iZjOjWdCNPkgWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007755;
	h=DMARC-Filter:X-MailGates:DKIM-Signature:Received:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Mhxk440LT2PxxKHKOMN2SJoT8kzVWFtF0KbYaITtHPI=;
	b=xhOcN08xwpTvCxQpIj5blR70iD3D05FYHqbxCgfmsnyDA9QnQUsz2Pkge5d5CUfzJJo9
	 ay7XkxA6ewVLGwjo49BqMWd9Dq3LXPjcVHClU43xP7hcmF/M4HHEKEPDwQbowWSWABzWB
	 5iKNBUp+5UYc7lrB9k8p2W4YMISnT4/DRdJV7sWiapUc3iglUKIL8UY3mDuUhrd9P7YXB
	 byITKtqmIlWjGFYiCGE9wGSjhFYa4cjJzaqZjcNS2XsKSdWBiMzrkEBJ7kWNmjXN0mKDn
	 XqogZzErrHd8GPeSjC5RrkTxEVWVLUp+ukjN48BQbh3ppIhVAnZ6YA7GjXq6HbraMQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=richtek.com;
	spf=pass smtp.mailfrom=richtek.com;
	dkim=pass header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=0JcU4EmJ;
	arc=none smtp.remote-ip=220.130.44.152
Received: from mg.richtek.com (mg.richtek.com [220.130.44.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CA4606A32F;
	Mon, 30 Nov 2026 03:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CA4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=richtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=richtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=0JcU4EmJ
X-MailGates: (SIP:2,PASS,NONE)(compute_score:DELIVER,40,3)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=richtek.com;
	s=richtek; t=1796007745;
	bh=Mhxk440LT2PxxKHKOMN2SJoT8kzVWFtF0KbYaITtHPI=; l=2216;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=0JcU4EmJKGPdx0tz3g/p/JHJKMlWVcqEJHBS3JGHLb7pL0gzVwjFk11noodIjRr72
	 trSvhFkn4wDCa5dwyLOWwABCYI4CDRvlYTnon6Xxow4FQtZrIP30TAWA0afgTFNjbT
	 IW1JISaUx5SnqyOet5k/6V/Fr2SCYWn3lgZVlbm5l+KM118FeRxMsTth9KXhYljf/l
	 oMXoP48t8eoYNqUgeURcrJXpE67m32g5YDr9k3/3mKO12vPB2OcZc8KAzp88tCIaVX
	 /n+eZVlDaRNLJ9NtvR2bN/bMDWsGX87UESC4bi+1tJ70JIfI9o62yD7D7G485ZdmsF
	 n5kc3KuEHil7g==
Received: from 192.168.10.46
	by mg.richtek.com with MailGates ESMTPS Server V6.0(2325282:0:AUTH_RELAY)
	(envelope-from <cy_huang@richtek.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256); Mon, 30 Nov 2026 11:02:05 +0800 (CST)
Received: from ex6.rt.l (192.168.10.47) by ex5.rt.l (192.168.10.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Mon, 30 Nov
 2026 11:02:05 +0800
Received: from git-send.richtek.com (192.168.10.154) by ex6.rt.l
 (192.168.10.45) with Microsoft SMTP Server id 15.2.2562.53 via Frontend
 Transport; Mon, 30 Nov 2026 11:02:05 +0800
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
Subject: [PATCH 1/2] dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek RTQ2886B support
Date: Mon, 30 Nov 2026 11:01:58 +0800
Message-ID: <6420e55349f8dfbc5d72408ec07bc58286fe3f10.1796005535.git.cy_huang@richtek.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <cover.1796005535.git.cy_huang@richtek.com>
References: <cover.1796005535.git.cy_huang@richtek.com>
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


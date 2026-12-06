Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575049;
	b=JRMUQKYZLV43yzbqHmO8t5WM6aqCs9L8PuohnwAg6smTIJmgWuqsh/d4KgpPYrvd3vss
	 xfcRXHK9Sa4tNaYRykjbWrCDTVNC90pHpSl+Fm1X0gdOsjsw22C36DTDAy4ZjyBdjxq92
	 qM845Mz/c1pKoKLWmPnAurxA8LXt+lsWmILLNSAMJEMpuVZrfAulpoUvGnPr2XrWtwpvE
	 9Gg2GWnR2Ez5gMemCob2JwnPErOgMh5967TEovNefW9kE31WV0KM78KJTvNowG9WU1aT3
	 CVT8+EA6bb4oN1MgNW2aM96770Rns0ZKHVnj3aD5T7eu+U6irjsDc50CU8L83UPc3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d0YYAtaWl5dMm1bF3k5/J8PqNzhq2fHsa10nmZGUYAQ=;
	b=n7y57J3eMdlz2UTHGo5iVvJkpGRhUnm4wvvuXUq4zXLq9qhrQ2OGJTsoR3Y4jsnBzXqy
	 MT0Vs+niad3G0zMu8r71cIDS0b3T3qIq3Gr+ImYqyCZa3dII/qnEFExtzcngFwg9zsUbw
	 8sI10S044uizW4CK3k4wfToEOa/DeciyeoTsavbsIiRNCdcvLO6fv3S6sMASmFnmubnYB
	 HqC8B2n3JEk0d+wIdre3kEEr/EtTE9nMV8D+kutIuF7F/wen1GYK3PjIGvc7M3q/IFPed
	 sPD4BhB5BsJWIb/UBOXUJbqTJIISNeiIxmVpcLnNOTJsvrEAX8i7i3qXwG2bbqfWllg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1tSL9sQ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D49606A31F
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 16:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1tSL9sQ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d28f75d62so401863466b.0
        for <linux-hwmon@vger.kernel.org>; Sun, 06 Dec 2026 08:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575047; x=1797179847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0YYAtaWl5dMm1bF3k5/J8PqNzhq2fHsa10nmZGUYAQ=;
        b=w1tSL9sQI8Cr2HeCJLI7FiIQUJ03i9i4DGSKIzaa3atqN+15VXovyZu/QN4loSoB7s
         xT5SAN80sVlHK+oKM8ogqyzKqel3dQVBH1DVm9mH6bxaMXnuSfKK7eQUKuqzRvWw8EJv
         E+XdOaUrFsmUVl431C/iFFSnuEUruPfmTH/WdKnHomPPRpXoO8h5ymSWaSxJaJviN0Uv
         a5kaWChW1uZkoPyy+z9V+u9ro38WyE6cEGPAj6Ly+xWDmABBq714kDb4wwP5yHQwYMcL
         eJMKK9V+MHIyR61VTzZrrk6OheCY6smnQEwkZ6awjoKIfnvRdyWMp+lc96xFX9LJTTbg
         N5Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575047; x=1797179847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0YYAtaWl5dMm1bF3k5/J8PqNzhq2fHsa10nmZGUYAQ=;
        b=vhrjfHwqGFHiakj4Mqd/jrDEDF7P5WsfaAsT0mvEo6m433QkIxNGpQjdGh8t1QIk0X
         Tju24ap9qNrdpan/w/PwF4jaVT3HLUSi0rXReK1otJzaI6bnNjeHgPnu2rnhu674VKV+
         0khTWIoEdVRWE79VFfGtBDT3ZremRDksttIj6nGtesaM9di32l4KdJN6Da6QOLHyacbP
         q5P9SEagKa5wP3m3QU5vP5L99qfGJyGS9tMits4nAK0+OZBC+cxp1zMUWXp/e133H/vd
         JBXX1/zlfDWTVzTQNS418+lIgE/7UyJTMmAyuieX63VoiXRnNATAKVpdnMAdV3okPfA9
         sMvg==
X-Gm-Message-State: APuU4Z8ELjFQBoIEYsHi7kg7kA/Gijph24hwqL7ah/S4KCu3oaJCIj+d
	BFAc0tOrjEygF1olv7AwTWWLAaSUjZL722CEUOHvODM6TsGtUtNeP6hWhyF5xq8L
X-Gm-Gg: AZFdTZdt/P9um/A/r1dVRYgoHaFgVlMKO1nfdxdjB0NbMgAU6rdIK+kF4J382+REbKr
	wW0Jsyl7kItNraq7urpZ5uc8lJqbnG6ingDXAwdK01xNAys9AZDi1lRSNm/58E/eJaN/qJXrXQC
	G+1qh7fqQGTaIC8c1Gp4nZbzWxlDo0d27SDAzWmwRLSPYB3XQ3IpcNpo6OwrpsNtgYMGtjtTz2L
	Kdx8dEwD6RP19Gj3pRchIARMBXdKatjcZO7A2c7DwJb4N3MQMRVNOcHXAfzFKrhA147rIi8Lqkv
	LlZNKdWXNjpLbyOxUuRaJoyYwfECeX2jNLYofnMoVPnmLaTXlAghSTeOBlfuBvb8arE9wHHHPrq
	DJ19g3V/dCPG+CpLO2QghkhdTMEjRIz+SnOqa6KYvxtG9TopiBEbKohr/7bYFFlaUOrBTDYpIXo
	jGO3wCehMb3UW5qbbPqYV9wwCNSAZi4vESIbP6SIGT+EZ3trHiTJnCB1vQ/BWP2NJeHe4uXjzH9
	TaSpg7rvCcV5hXsce2FpwbYWNGVIqUDXLKUi6zMmcJjDvpNCHICyQUUE2DX0FHgnWN4iglylKqV
	wl++HPh4hliRFWTpiioTx/qPYN3ktBjphoKyl6Fabbwz0+HDWdSm+KcxcaQsbMt5Yf7tY0rZwIp
	Q0ruEkKHXxOI=
X-Received: by 2002:a17:907:c08:b0:c2d:bd87:7fa7 with SMTP id a640c23a62f3a-c5262212472mr458801966b.24.1796575047202;
        Sun, 06 Dec 2026 08:37:27 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm351042866b.1.2026.12.06.08.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:37:26 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: hwmon: ti,tmp401: Add channel nodes with label property
Date: Sun,  6 Dec 2026 17:37:16 +0100
Message-ID: <20261206163717.13924-1-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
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

TMP401, TMP411, TMP431 and TMP435 have one local and one remote
temperature channel; TMP432 has two remote channels. The local channel
measures the board where the chip sits and a remote channel measures
whatever diode is wired to it, so only the board design says what each
channel is.

kam,am335x-emperor-mini fits a TMP431 in place of the NXP SA56004 on
kam,am335x-emperor, at the same I2C address. On both boards the local
channel measures the baseboard and the remote channel the FPGA's
thermal diode. national,lm90.yaml already lets the SA56004 name its
channels through channel nodes with a label property; add the same
nodes to ti,tmp401 so the TMP431 channels get the same names.

Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
---
v2: https://lore.kernel.org/linux-hwmon/20261118174334.18759-1-bruno.thomsen@gmail.com/
v1: https://lore.kernel.org/linux-hwmon/20260730133058.14731-1-bruno.thomsen@gmail.com/

Changes in v3:
- Drop the needless group parentheses in the channel node name
  pattern. (Rob)
- Drop 'items' from the channel reg property, so it describes a single
  value. (Rob)

Changes in v2:
- Rewrite commit message around the board that needs per-channel
  labels, rather than referring to other bindings. (Krzysztof)
- Quote '#address-cells' and '#size-cells' consistently with the
  patternProperties key. (Krzysztof)
- Drop the new example and extend the existing ti,tmp431 example with
  the channel nodes instead. (Krzysztof)
- Reword subject: the patch adds channel nodes, not just a property.
- Rebase on the new "#thermal-sensor-cells" property, which moved
  the patternProperties context.

The "kam,am335x-emperor" and "kam,am335x-emperor-mini" device tree v2 series
that uses this change is at:
https://lore.kernel.org/linux-devicetree/20261118175209.20829-1-bruno.thomsen@gmail.com/
---
 .../devicetree/bindings/hwmon/ti,tmp401.yaml  | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
index f283b567d5b6..e23fb3904221 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
@@ -30,6 +30,12 @@ properties:
   reg:
     maxItems: 1
 
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
   ti,extended-range-enable:
     description:
       When set, this sensor measures over extended temperature range.
@@ -53,6 +59,25 @@ properties:
   "#thermal-sensor-cells":
     const: 1
 
+patternProperties:
+  "^channel@[0-2]$":
+    type: object
+    description: Represents channels of the device and their specific configuration.
+
+    properties:
+      reg:
+        description: The channel number. 0 is local channel, 1-2 are remote channels.
+        minimum: 0
+        maximum: 2
+
+      label:
+        description: A descriptive name for this channel, like "ambient" or "psu".
+
+    required:
+      - reg
+
+    additionalProperties: false
+
 allOf:
   - if:
       properties:
@@ -75,6 +100,16 @@ allOf:
       properties:
         ti,beta-compensation: false
 
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: ti,tmp432
+    then:
+      properties:
+        channel@2: false
+
 required:
   - compatible
   - reg
@@ -103,5 +138,17 @@ examples:
         ti,extended-range-enable;
         ti,n-factor = <0x3b>;
         ti,beta-compensation = <0x7>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        channel@0 {
+          reg = <0x0>;
+          label = "mainboard";
+        };
+
+        channel@1 {
+          reg = <0x1>;
+          label = "fpga";
+        };
       };
     };

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0


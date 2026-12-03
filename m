Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287651;
	b=SfppqKgLF/nItScIHjc3i5Qi84YFCjgkGLJPPJ9ZqfAZImATh3MlSHo8XFLnZufA8mBS
	 1glS2tfoURd/x7UXutEgQxKWz1OMMaLvJ/ExbMY9N8Zx3fhBA4qPd1PwmKBipHp5bVaxA
	 G3ZW7Sq/KXMhlfqnTUCA0l10WXkratKIgElr4WadfWuw9TZrAazvmapjFVecvXLWqFXc6
	 Cp0QQFvrKP55JvrDTM15sGLpS0YcWtHsdR9/OFY9/47kXd+CmYzI7W0VIS4/8muSu43ey
	 9e2bqd8GXlAhJixf6mz0ggLXXoWjAq9YUC8Usc6o535tMBYT1ytB+nk9na739WXFrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
	b=QO6dtg/m6JOLiTe5TXZ3X/7lXSVs3bTkzFPn5LnyUckqjgZIDIaE41ZI9XtEmJDmKCPA
	 4S+GZsd5b5pr9uPrxVSAsMN71JEd2E5vpqkyW3UJjlFqskCp09vkvxm7CykeUlGFM73Lu
	 ckebDiIO+castjGBx04Doql9Ml4+uSoqN9JUN68gFPFgsXDdem78Dl5EZBVBKOueWFDzR
	 b+/kklBJPndsLB1P0fc8ahh7zARek9d3xbc5o3PfdPdAtcVm4bpVNrsiPqRb/xLfO5yi5
	 K644e30zEznDWwjrRs+5rmwNIxD4NJPWJ0XDX2pDiiMPJy1qbe0Yw2QJ6x9ymssJb1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDgVXAH;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5BD606A32D
	for <linux-hwmon@vger.kernel.org>; Thu,  3 Dec 2026 08:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDgVXAH
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso2649832a91.0
        for <linux-hwmon@vger.kernel.org>; Thu, 03 Dec 2026 00:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287650; x=1796892450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
        b=DSDgVXAHryAMlQwGuxRqy2eBkCK/OxC/Pqv/e/r0BUGm6VgMthw/Qfl/V4ZriW0tii
         YamNfbPse8/Ayl44ftYa6L4o5oetEPTP6wu/ErEEuA85n2wUyF/X/W4+g5qfLMNArQCb
         FtMb6rI1v7xK2uqxc2A4IUmHXXgUNI12+yIUF0TXh//+e9ffC8SboNDqMLTLX14q35TQ
         jivejrQbk3QBl9Yc1W/f8mDIw8NE2vPHB2hQ5waZQqRAwtznMrFVP6htuPo4GatntwfE
         bx6LyaZFyHBxup+4If8hC79mUvtBd/SVtcSkH9TFd69AqkWbrW2Ci2KreGBupi/0gLMm
         GNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287650; x=1796892450;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
        b=zIi+yzIkQVWpyfb6a0ZbeYB3pxS0yx9+ZquGlphf3r7Yb7sqryjdk97KpukdNqR5H7
         AR5fb3rGZCNlLbz5WCOXzrjkjlOf7eMmY1PeTIjv3Hu/8PuBfG2KxVBy9X/JQG7sZzVA
         v0k5zX11CcN0njJImEt3L+ZlaLwbLs5YhX2pMNkRzfACvuuMhK/jH/6bNi7/ck2fRobi
         w4bVgDo8InefVxapPSGVNyvkYkFK7dg6DBDB9noIn2yjFxdniGlYgKuNSEweasJDykfu
         irGWdeoJatx590BkfhjuMtmA6GprBKC4vtg2k4ejAflFpmpiJX7taG/tOCMK6sVLQaHf
         StLg==
X-Forwarded-Encrypted: i=1; AL+hErFboMkCFCU8i10tQdYmC20OpUEVcmtkZMgUZzXW30g048EMLtmzJNkw68VLKJjtZVLspxNZdevIqbtVTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7QQyKz5a2NDyUW0VdgIykSuHYJc8RhY9VcXgTUhdfrtmmCriA
	S98T6UON3tVr0C9wwXAoM5GIB2fM/2tnw1gAmm/iam4B6ZSEtbVyoyEe
X-Gm-Gg: AZFdTZfndRuPpY/YnR1YqVLAjLxFH38B3tsYEDEcB+VEMtcP7ejWy/JsTUJOPB/Crl1
	sRHnD7X6h9krn/G9nAG7l1Lr+e+WEYC+rRVl6jfKrSUyQjv2kwAaDTv6mbYZwvnNANDknrWuxVu
	h3zZh8mRYBEd01xVdY63td4fhrnLPuEUgoDqtn18+bRpEunqZRAfTM1K5cG8HCg91jA1fExXSka
	jIj7pas+k/Lw5RUWvElgqgY3iRYYY9nwp1hZC69edrycrvd28XiQJpr0iBgGR8wX/23FWf2fcSp
	mTG1GxZpqSog9jGoh7MjRBBKs4vSwQc1uadrUh+zkQDG3H6kMK0/I24wSc2K6OL98r83hXqLC43
	z7MLrT85CexdXGq90xIcM970kkKcUux8c/n1qLXUJX9Hg+6sc9X6tht342sL5zl1big6aKo6hf2
	fs3JWBTkOtxQdix0JwxPU6IVvM87A1bDkN41HN9jCC+49qzm17vaXDEedVgs5zWoeyCMwN9Ocs/
	ioPddmqqu86/CMtJw01C2TO6F7hCcfYzSjj8+64TdoxdFc722qNCWWX6Ez35ur8l/FTKiqXtV4j
	MSlPiF4njkdnTYhc6jxjDX5poTjoOAQGqI/Csar6Z1UdFal4eNwPyQAw47ufODJvNfL6dwWDue1
	o0Gn3BmHe+xdNEjTNAWPyJW8jeutTWGTm
X-Received: by 2002:a17:90b:17cd:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b41c8fe346mr41701242a91.27.1796287650416;
        Thu, 03 Dec 2026 00:47:30 -0800 (PST)
Received: from cs00-MS-7C09.. (2001-b400-e350-ead7-f2f8-9ae3-fb38-7c5e.emome-ip6.hinet.net. [2001:b400:e350:ead7:f2f8:9ae3:fb38:7c5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm3237475a91.9.2026.12.03.00.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:29 -0800 (PST)
From: hsyemail2@gmail.com
X-Google-Original-From: syhuang3@nuvoton.com
To: Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
Date: Thu,  3 Dec 2026 16:46:34 +0800
Message-ID: <20261203084635.5694-2-syhuang3@nuvoton.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203084635.5694-1-syhuang3@nuvoton.com>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Sheng-Yuan Huang <syhuang3@nuvoton.com>

Add the Nuvoton NCT7719W compatible to the TMP401 hwmon binding.
Disallow TI-specific properties for this device.

Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
---
 .../devicetree/bindings/hwmon/ti,tmp401.yaml  | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
index f283b567d5b6..46f916c3a078 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/hwmon/ti,tmp401.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: TMP401, TPM411 and TMP43x temperature sensor
+title: TMP401, TMP411, TMP43x, and NCT7719W temperature sensor
 
 maintainers:
   - Guenter Roeck <linux@roeck-us.net>
@@ -12,7 +12,7 @@ maintainers:
 description: |
   ±1°C Remote and Local temperature sensor
 
-  Datasheets:
+  Texas Instruments datasheets:
   https://www.ti.com/lit/ds/symlink/tmp401.pdf
   https://www.ti.com/lit/ds/symlink/tmp411.pdf
   https://www.ti.com/lit/ds/symlink/tmp431.pdf
@@ -26,6 +26,7 @@ properties:
       - ti,tmp431
       - ti,tmp432
       - ti,tmp435
+      - nuvoton,nct7719w
 
   reg:
     maxItems: 1
@@ -75,6 +76,18 @@ allOf:
       properties:
         ti,beta-compensation: false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nuvoton,nct7719w
+    then:
+      properties:
+        ti,extended-range-enable: false
+        ti,n-factor: false
+        ti,beta-compensation: false
+
 required:
   - compatible
   - reg
@@ -105,3 +118,13 @@ examples:
         ti,beta-compensation = <0x7>;
       };
     };
+  - |
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      sensor@4d {
+        compatible = "nuvoton,nct7719w";
+        reg = <0x4d>;
+      };
+    };
-- 
2.43.0


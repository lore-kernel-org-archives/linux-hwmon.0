Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147153;
	b=CAViwQWO70fpdYgCUn2mJ/1UmPJ3IhifmvFeC8MR2G5unNlm9zUxMHlyBCwmn/kZh2rS
	 AW3w9uemgTVkGWUfCZjmnGfjKPB1YyuRMEb8NfQgrSGLPnO8Cjr8qyo7PivHTZwGIvrZC
	 jXpkoTX2iVFk37AQq+SgMNg5AX8TeJNi7s1aRouyHxQcH5zxK6/thaTb5beKE85kLEF0N
	 nOy0ttOmM17er1F7ECobIv3OpCgUSCBrtkAW5lt/dD4eCoyHNsOFM5exuJ/GB2ntQQa69
	 K/10kdiuGMhkYciNAyrScWCPOLEZnGdjZS3Am7z78jKaaMXYcJYyVpWHQga5kRM5bNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147153;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Vq+/yFn3S/i9VMwFV7Bs+WzLejB+OKw/BAOEwmK1Wjc=;
	b=3eTHhDbO9NTC3UF2FU3AtezZOfOg+zaRqDXogkNHOmEv/wQu7mhCanrUba8b31RwRE3v
	 fkL+U3ErQ2DSqt+80FWnjIjknwcuQXsa79ic4ZLZgkCNTZXmNe7ZHngO3Fs+FO9vGlCpS
	 WXnWOcNGGmDpazimuVzxcNDQ7A0SD92tN9ILbVPwjILDo3FqlkyhIRY+uDC0jdAsgm80n
	 b2O2VBAGos/jT0J5fXYHQKy6jq3ZDI0YzeZzS4ddz3EWvBs57tj3tTXky4bnwoRSEHi30
	 y+QGrl6k+btcVdELjueU0r2m8itUaoQldHBVlkvo76sKoU2dV6ztKptonkIwJ8TpvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CuiC8Usk;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED38606A6B7
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 17:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED38606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CuiC8Usk
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cc751eddf25so7400946a12.3
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147152; x=1796751952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vq+/yFn3S/i9VMwFV7Bs+WzLejB+OKw/BAOEwmK1Wjc=;
        b=QLUhSNbgkDZ/7d758O2FLlxnt9J8qpPSJmnf7U2SoUS8cQQqXP4Z9ls3LD447BNVgL
         yrB0hl8nG/aS7FO1MSDpuP2548Y+rdq5tkwaAgwF/DyabK43OHVoXDbYrPPQbThwwB0p
         f3BnmrhALZOHNdDcIcjJmizer4Q+yZKX1uIYX+z8id5cOIvZQzPBclwgVbdIloxOuqED
         k6YAIgcY/b4kcX7NuQGX2FYU0sntFNP6pRtm/XSUdMj7iQNFaDRUOjtODKrdMRqefaFA
         IM4gOhlZT+jip4uq+Fpqh27MpyEgc4wd3WDBCfA9ZOz86STwesizubli6kX0iQ8QCsn7
         F9fw==
X-Gm-Message-State: APuU4Z/4eZIExwmFDSoIeCiUOHcduvW9Ait0hXTr38hneT/Y+n+MjBOM
	Sf03kww3XXqEzcX0/IB0GxbEj4SsV5AD+aiEPHyTg1csYdilzRFzjAxiiWg1zf1iELCzng0vZeQ
	kS6tHlDPk5elxxXENFYy8yionjWdYjfUl2l5LM7z87snlqIYPOYDEx2ItFNT7thYwy9B6lqKyrb
	nB/2cqmrAgErCB9trx0xWJ9KYQZI7TzskUYuabyeaUg8t6tJDQaFbsjFJz2k/Dy++vo7ncRtNWY
	/OHBsb8DHaaZff9o+WRw40=
X-Gm-Gg: AZFdTZdQ58QnIknxyG/rCIavtDpoAdfQeKBWOeeBvnD/bQIPvwjw/Q+ZZ0yDTJ06toR
	VHULHdP32t18tS6rlUBOcEyfdCI4mjtq4mIsMwfYn8Ns/5EEQM9Y30Bt3xU9ojzB/SbEiWd5V7I
	FuZx+tQd6OSpodN/Be9AmpqZQmt4rABu4+lw4gTG2MYzcOALnuT1WEuAxLc01Gld9V4RxTaUlWm
	1yGrb2sl+40FHgNNqrWjudtrAYk3/9IRULiE86cM/PU+32JawAsYkKZk2aspI5caIzqowobtMRy
	6P180GkqYkCaD/9+obqOVipFh4+ylM69asnYLD4MSgXwL5YkElhmjpjE+DmmVvL6C5MHFHR6DFf
	RrToi1Rifb3heRzVKwWKnaEVnD1CwecWMz5lcxbL3mOygguKSvw5Yk1ylRVymrZEZLtjTLiWXNV
	uNtXR8SXqlvRvxR35nszKdXobTyvCU456I/98Evjd2B3w=
X-Received: by 2002:a17:90b:4d10:b0:3ae:533e:7e40 with SMTP id 98e67ed59e1d1-3b41c8d9bedmr36779210a91.23.1796147151646;
        Tue, 01 Dec 2026 09:45:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffad038sm10741337a91.3.2026.12.01.09.45.51
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:45:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67bda487981so15314209d50.2
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147150; x=1796751950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vq+/yFn3S/i9VMwFV7Bs+WzLejB+OKw/BAOEwmK1Wjc=;
        b=CuiC8Usk+IXJOWx5VJ50AegviLNnyuDUoAGDoxcPJ9StAlOfjr8lfr4wc04iJ1eO4l
         b0yz6cMT0VAw4qoloBuQgZ9wiW3UT+rYZkNswGKAgGHiQRwrB1GY33pX+3CuOTQy2lro
         KOc114d3xl8+ZVLZ4PV7/M+bCN6CaiTWuRlWs=
X-Received: by 2002:a05:690e:1907:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67df4528b50mr15213927d50.150.1796147149790;
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67df4528b50mr15213907d50.150.1796147149166;
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm327221356d6.39.2026.12.01.09.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:45:48 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-hwmon@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH v2 2/3] dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
Date: Tue,  1 Dec 2026 09:45:31 -0800
Message-Id: <20261201174532.3114634-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 is electrically identical to the already-supported INA232
(same calibration/shunt/bus-voltage/power-LSB characteristics, no
configurable shunt-gain). Add it to the compatible enum and to the
same ti,shunt-gain/ti,maximum-expected-current-microamp exclusion
lists as INA232.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: commit message, description]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
- None.

 Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
index a79ade3142fa..410d2deddcae 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
@@ -31,6 +31,7 @@ properties:
       - ti,ina232
       - ti,ina233
       - ti,ina234
+      - ti,ina236
       - ti,ina237
       - ti,ina238
       - ti,ina260
@@ -117,6 +118,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina237
               - ti,ina238
               - ti,ina260
@@ -140,6 +142,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina260
               - ti,ina700
               - ti,ina780
-- 
2.34.1


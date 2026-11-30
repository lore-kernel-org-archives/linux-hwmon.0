Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078011;
	b=L9xQi2vT7EJjbMBmSUsNYXzj2cf96w5E0MuMoWQ0dvKpyJ6i8WYOVEYrc0/h58MUCOBx
	 sMokjoJt1oPQsNTv3P9Gq/DWQJ3ohxAlqG4PgxRHA6zgt7HI2OIUODGnirgsG8dHzQXrd
	 NROc7gVziZxedT1SgD/mCVCtAWGMn0RWnmEdFmaW7a4febJ4bVFn1CLZ/lq619HqVG7EM
	 lmpLEfyyBdP4M+G/phCQGx0lTMvGWOpNz8cOW1JGCLnCh++rYUEwW1JK43usZt+e2jenI
	 EQy17njM/GUmQSWxh+B3nqC0YE06Sp7sGv9oB8uQm2WLmWOJtuJ5fG9iAW2qG0qE6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078011;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
	b=GgpOfPoJYXcACSKXL0u67dzTdpNn02kV7avuxvIFrkPBDo9T1hytFZIcsdRo7pir2r5z
	 sy7zj5Y87nWHWoQuoOzGRtwMblsV6j+AhiaoSbQKTsGd1pvleUeMCKUDvi1P/W/i+4zT/
	 xiHL6nzZsXanK8BgxoDkyOkdDYJcIrBNkxbfqjwqRopEuyQj/tlgrx84eb6afr08IiiJO
	 KHuR3957WdmixvhkxpcSt6Nt05b7I5z3PuKQrXb03VPBitm5fFLKhgLZqeJe7842s1cfC
	 TGwB4714bdBgIbx2h9MhZF8efjoSclGHkHH2upqTzPgqJ4uf2IqpbWS/tlZOCmwOUfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DpDw+ptB;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E59B606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 22:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E59B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DpDw+ptB
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso6090061137.2
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 14:33:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078010; x=1796682810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
        b=oPf8N+3zRwBcGT/swYYIifNwP4qBwQjMXVupQANk6blYXeTS8Q2NYWd3QY59wCaadr
         LN1Y2z+Vp0P0CSe8kCdemTHlZnVReyXDUvr4DUKUzZEpQDPNo1Xwf/gisks3nQqs7yqH
         Xp1FHuJavJWB7xMzVJ0Lkhan0h2Zj4nRDp8M49VFEkV7xtHTV1yvZvy6XSfUqbtaNdla
         GThh7QiXw7csNrKMLNE/cw1jxMhvjGYgBdZPO4zU4f17EIcyCzk0s2mEdCoQiytQzRAr
         PWZGQtgJlG8eVkEskQj9+ewth+VK4/AfYbXWtl5HSVba/Y1jzgSJ0AaVYlPb/YbIaM/m
         0dqQ==
X-Forwarded-Encrypted: i=1; AL+hErHmHChyJb/F8o0L4M3mN0LvGKvTD+8+kybGBEui9C9CbnakrO1lFMOIT8TQx8MyH5K2jdcK6THez+rAeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/DyUhOmfo3nLco5WVF9zEbpRyKkUHSZRvgWWHAqD8Qj88RDbER
	mHQ7XAmnGAPWhE47X7NcEE38I+Cc9lXwXtdGvhnygTn6LHjkOzqPtLmmInaJ0XJ0Ns9JFcjYBqN
	GQpSy6b+4P+Salk3I8ihRs5SAqjV4qM5wHbK+QIr19jT+v2BE5RONslr/4LJbt4fvRIPBAlUMlf
	jnA9NniJ4xvxyYsI/P0h5f7Zz3SGKPSjyGCZT8gGqjBBBd+MnyhBK6pMpF0NKH1m8LRVv5qUGzt
	m36oEcqDvTZ+WNaMsGOsPU=
X-Gm-Gg: AZFdTZetJ70Jf8xoY9rtgl6l7vDHR2k/u7uCHYTm9THD2fXOq6CouMKakgvxrUVQ98C
	z5Hlx41q40Uf8F2Tp852n93cPqIgA4+T3Jvo6rlWPZ2S6AoWY2/aTqR/ysw3hTvEaLm8ZrKI6aE
	LYViBYUbuWq0QdIZzTT+WCHcgk3bXbKDz7DWnz9MVG+7+xi34lyE0xtDh4raz/5LgsUn56CmiOj
	gSJsbUn1MfOuh1yf1jNiylzxbAVCURhTjCv7JlGB8gs1L0t93rZ7pGCKfat9w5SAUPD7dqzhKeI
	3CVLBGPrNPqbgA7518y5B1hpFWLVv0j0OWq9v0+SFuw8G41L5i0IDtxAa4ZCq00EDD2mfxgBzlY
	2DNE9BzCgqWeLcOYHNx9fJtZMVzqLztGqXJWx6/E3kSVD3sXwmw/Uourqr7l7Z05gLbxPJEtFml
	PnirAzP33D2vhYFsqwEreFqnSc+/MhXXXc9ytPt+he
X-Received: by 2002:a05:6102:26d4:b0:7d6:83ea:1183 with SMTP id ada2fe7eead31-7d7395b6140mr23817805137.23.1796078009940;
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e1b3904sm2737106241.19.2026.11.30.14.33.29
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so12143100eec.1
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 14:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078009; x=1796682809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
        b=DpDw+ptB38o3OOMifOzMBtDzplqRRW8NOuG9iOPQZD5zhvJedW/PUrL6vIQ6zyfUDu
         U5brvNRsIejTCA3FSWntITivP0JeM4TVIqgom9sBeLdFvdoFMIxbOQHgmcvn/M7s+L2N
         T/OYZdvKKvXb/Z/4C9bk+vxYdnJ3Cm/coprQI=
X-Forwarded-Encrypted: i=1; AL+hErH/Tj7BJ7lS0zY1B9v1axrVfzvVpT/sUoIv5+DPgQKm+PoyiNRkLLeUQJzHHs4j1o02q6860TRWdCjLqQ==@vger.kernel.org
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr27778875eec.15.1796078008558;
        Mon, 30 Nov 2026 14:33:28 -0800 (PST)
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr27778847eec.15.1796078007760;
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 1/2] dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
Date: Mon, 30 Nov 2026 14:33:09 -0800
Message-Id: <20261130223310.2979752-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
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


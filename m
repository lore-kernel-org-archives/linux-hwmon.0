Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698623;
	b=bye0IPMrA+BFOFnkrTe/wxCaYOiq1tP4VdjckjBz87RQOb0Hm13ORX0LO2N7u777gjpY
	 vYYlLMIvaWPfIdwKgdd/yGnV9P2/SDyUKpofPkSUqadmsCRBSQ8psf40ev0dnBiSOTj+i
	 jUMORB4+9wnUHfMROQVsipb086F+9NRTFQCW/ZvVN5laagJn1u7QNgYqQEvbj5a1Fplff
	 tNTI+PVMNH7vkELb7UoZmrrVDbb+SompuHNfeeuHEJrmFcFRsrpVdrsFxA6nyJgzcTkqy
	 +fTd/ZmB7NSaviUrxGDxIN6QPga1CwqhvXuNku7gs90tiKAOqwTxW9TDjSpZvdoM3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=heNhrfcKwUwphESKwXHB9gFRSEMfxhEvSiNACc6J4FM=;
	b=iB/SId1qbMJ0jnmbVu1xpWzQNbHC2go6bs4A2lUOoph1J+92FjyRDP37w14XRTs1Rivn
	 LKQ5vN94SBio8FYlwYvgazkSCX8rr6CMmrIYxuidDpnvKTxk1C+w1E06a+j7InBrAZfQw
	 BxbeMu1Ji5YTDpGpzrMgCpQ/aLsGRKDIB43WZr7Ca6v86UdyCoLE8p9kMtfMyeLIsOH7Q
	 SChPqquLHiwE1zlUcz2Bvh+vTtiZByAIopkPmWiDvasuF8NQSb15Dke9ms2tYgufq/dCr
	 6drALjC9hh+bRfzdzk+Qih5RE6W0s68rfVbfaGdrR1YvdjPxAP81icA13yjqtBkJ45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yfu3c2Iu;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB41D606A31F
	for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 06:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB41D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yfu3c2Iu
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f2da990424so1109250b3a.3
        for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 22:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698622; x=1799303422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=heNhrfcKwUwphESKwXHB9gFRSEMfxhEvSiNACc6J4FM=;
        b=Yfu3c2IuT3uKUD5LYORz54mu7HWQFA8AM74x0ODDB2v4uwMKnccevGKAvNaoRkJTMi
         Zw+J09RD3D/AFPys+dyCHv9Qessv6Y9HtQF36YQIGZRKOpY/mebz4ocKslAbmKbvhIbu
         eJfSnYaLyq+sspR311vYmXO4bXkK/GfYs8XVJBj1N6l9eEkKdLtKlNLog2tV8QpIcgmK
         cuME1cbVvfYRTdU6E1pFU5W3UOiqNofiizICwqCewtXWOAPXe2M8GoEjzraJCavS65yj
         mB0HMkwQHljoshLuE0a3ZOqEgKc9QdEqwAXhkqAwR4OQDBBQztCEtLqlDSYtlSn291VX
         S3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698622; x=1799303422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heNhrfcKwUwphESKwXHB9gFRSEMfxhEvSiNACc6J4FM=;
        b=mImu2dgj5FcMialIwCmal/OqKNIHvC0/emcb/fqxC9wfQc3fNFURwqlhPBvKHZiYWx
         slliFdpVT6BLvz9pQOsG+wzO5mU6nlzH3LfXZDBWrt5zxfDoKEkgqVRiiO+wI6RRmXeo
         dP7jhZEkJdiIGmoLL+EmcYa+DN8gG4RKtOer/5XirwdT/Orfc/4svkv7Il2TCVrpeuMl
         2B+SHDdKtIjGcdsdCX9ylfFKwjNVP6FTQ9EX5svo03dkiycRwxeoifQs+WTy378gzuWK
         3nPjEH2Hl08NmENGIc5CCm9/lWrQNLo1/00H4IYcnQZFVY8pcVoobxo22KIm52Z7N3iF
         SeIQ==
X-Gm-Message-State: AB4q+uGUbHn8r0aAYU4w9UYJklH8hVSt6nSLy4NCeQrkwxFCF92IqiE7
	n6Zux06druBZlldgJjHSLGjKe5RBuGptG6rr/CufMocQh/hZ2NZ1yJJz9iBW4j2YRDLBvVct
X-Gm-Gg: AZFdTZeiqFkbaybUl0OdAqn5ePnVRxL9iznSH0L0gtoXA+EiPjQlAYVV5ytypxlARP6
	bONVS4hF8CFi/EC4NJaziDwQziOENR1UC94SXHbPnLNY7P8tkGR5NnAbYCMGFNUkK0WRb9Mzcnq
	hwAxUG8xjYllwv7hRi2a6mtOkiAhrdxCFJiC3w7Wj12ETnLmeuwzfyRZDB+pEDKvji4iEf1ia1J
	pZZo6n3O83UI0rZOzBNxwsmX78GgRM4ZYge9PzXFVDBOLUVhByTKUqbD6X5oqWCJk+hbOSX8iT4
	9WU9yrh8WS7gGzDimGpd3hf7/CCFVdqzzXVUFb3Q6ryZdALXt5FKQ94847i1KnAWqnT8ij6lyOr
	JxO8bQ6p4pj+YgsRqNrkkH8bI1G+moeHMf+d70BJubf8acA9XGVj2hIJIiBVk4ZoEU/ouPCNn/+
	N8PPsOqdJ0Xfb6JjKI/Wq52/Y4j2Okgma+cjSKO1IvxuFPyQPFVNcV1ngPgGdEoT3+PVwHJSqFO
	WfzOZObYYHMw26m+OKdpVAQSz+OzBJranByGkEqIlCErp+j0gjML54ZSu5NbuNwqxXNdKRIsjrE
	dpSdAy5AtFWaibMftbmLEOqjqMz6x/LlJorMdnq9R0gJtaF8x8vCV54GSUHyf5SOEOa+ed6r47U
	5yWYdhnldw+J/m8947qBmlmHxEubUl5CHBmB+2/dezMWkgj2xaWhJIsp77JXvj88wq5KnuOAd5X
	gZ
X-Received: by 2002:a05:6a00:23ca:b0:8e2:80ca:5329 with SMTP id d2e1a72fcca58-8f274e26ee3mr23902920b3a.52.1798698622136;
        Wed, 30 Dec 2026 22:30:22 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm25571989b3a.50.2026.12.30.22.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:30:21 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH] hwmon: (ina3221) Use the sum register range for curr4_crit
Date: Thu, 31 Dec 2026 15:30:16 +0900
Message-ID: <20261231063016.831-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

The sum limit register has a signed 15-bit field with a 40 uV step.
The individual channels have signed 13-bit fields. Applying the
individual clamp to the sum prevents users from setting limits above
163800 uV even when the sum can exceed that value.

For three equal 10 milliohm shunts, a 20000 mA sum limit needs
200000 uV. The old write path clamps it to 163800 uV and the
readback becomes 16380 mA.

Use the range of the sum limit field for INA3221_CRIT_SUM only.
Keep the existing conversion and individual channel limits.

Fixes: 2057bdfb7184 ("hwmon: (ina3221) Add summation feature support")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
See INA3221 data sheet, section 8.2.15. The Jetson TX2 Developer
Kit DT describes three equal shunts. Tested sum and individual
readback with a memory-backed regmap.

Found by code inspection with Coevon. Codex assisted with the fix,
regression tests and write-up. Tested in QEMU on x86_64 and i386
with local KUnit tests. No hardware test.

 drivers/hwmon/ina3221.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/ina3221.c b/drivers/hwmon/ina3221.c
index 35aa255b8..96a3c3fa6 100644
--- a/drivers/hwmon/ina3221.c
+++ b/drivers/hwmon/ina3221.c
@@ -455,7 +455,10 @@ static int ina3221_write_curr(struct device *dev, u32 attr,
 	voltage_uv = DIV_ROUND_CLOSEST(current_ma * resistance_uo, 1000);
 
 	/* clamp voltage */
-	voltage_uv = clamp_val(voltage_uv, -163800, 163800);
+	if (reg == INA3221_CRIT_SUM)
+		voltage_uv = clamp_val(voltage_uv, -655360, 655320);
+	else
+		voltage_uv = clamp_val(voltage_uv, -163800, 163800);
 
 	/*
 	 * Formula to convert voltage_uv to register value:

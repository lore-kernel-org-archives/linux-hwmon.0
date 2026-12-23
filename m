Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028483;
	b=tuC87aq7Bov9bHyE9PiA9ag3T5gxtqnQ2c9FKSV6wiiFuaOaDnd6/S0tFNChxnx3SxVW
	 JUxDMQDCJGToQ4+30uQZfS93Mj2qE5DBYQeAucyfPDcFM7BVOwTPPOAH9oC1Vz3f65TOj
	 7hFpmzW0eVMVJE3Fg2O0xXZ8kSRzq/xdvhIA+SRQGfU3cz14b0tAtRRC7MPgEz/CA7Xpo
	 5hXiRU6EXl1+lyWN5+C7gxzz6mRllCCLA/3jPbn+WM14q3xl1O3emF2r0Joxu/m2gMoyp
	 CicbfJZ0xuPlxT7WT2ARLkQAR8IkmyzPDjchyel608OhDSRk+Di0ztyZXTP+RLDsr2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
	b=dAxheygEQm5fQoT4Eo0euOKgIPVvU9aiIsOevBYZmUYF7iuJPADVRyj3Uiih6kczas9u
	 VtNybyY3cF3QkGthlWkSOs4enfTvPm7BuQGyOFBl2oan2GySjyUEpzKdlN/rfuy1Om+zr
	 LCf4fBkm/D81pO7Eva1+nYBZcTCeazIb33OEQ3+V3AnE5OnEfa1b/xrtUf6cRSed2UW0H
	 uBkGEMzC71CTlY9BEjIEwZKDwaKkFjpbBiEmtvDdiaoNR3HJUWPLciThJplu+I/Q22K6Q
	 jwdb9+7PcmO/vVUJD6RRKY5ujV1XIUfV4V7BL1xyhaTicLC1fL0aHxLo30UPRRvMNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=opEZASCg;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794BE606A337
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794BE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=opEZASCg
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c526cd606f0so255685766b.3
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 04:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028482; x=1798633282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=opEZASCgqtQkxwQH43GUa5Xri+UgXzS8dBNnyiO1eGvIvgY//p/2gEkrz8q0a7qGyB
         f2ak5Atm0JoLm8VoQATDBiF5Wy/fk0gSKIv9E9zSyJpWOU7Yzn/jIVZBMPxWp3kIY6f6
         UfZWqboK3OknR58IT+wteRR/yqiSV7XalzC1o635sgENsEVNwMNgwG9j+q6Fclr1jF8E
         vCEtiMSgtCjslnj12/B8wIlyUT8gMppozxBTJLSaxamHyo+KKHDkKsIaYd34x8lSaFUh
         mhq98aCYH3m04aMlR/IPH/TjuU7iXGp4py64UJp5Q27deCIvcG0t9aDBO8xr8O+7+B/A
         ojwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028482; x=1798633282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=R++83dvXwPLTU5dOumYyc9D7+IShsJOkihWnqW20Ec0OiGm8Hmp/I+TVpn26ioe/+v
         9NzWY01hZz7qA8meiDmgMHYRIa/amS+jr2hSuisF5xD9071soSzwS5P29myctKr0p6/k
         EyzHBo3n1zwrbTE57y0MM9ZiDFvBETv786VMvxTzOjV6GraXaktAKcuBgXyoasX9P4uG
         mHVaUXbkizrtIIy9UWdn+8XPPS91LMroQ5jf+RGAKbRysE56wNNCmkLIyZ2ikdaZozuM
         Atxny1pBkm9QYDaqcDrA3uOAhQwD/nX1n2jALVWMGQz4hEMr+snaKLmP17HStK2PnBHA
         dCLA==
X-Forwarded-Encrypted: i=1; AL+hErE2DEP7eHiEsXttlfgMglK8Oz7wMXWJkw1EO3vhNasKJ1GYg+W6FnxWHoqmTyZ56V6HoTy0h2Oro/vXqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9GZfdrEAprZ4kpR+JB62Xn4QTt8aL+eBIkEi4Vn3SpykZfx72
	lthOSVdlpxOHeHcUNTuhg4Xm7rkRbmtCLRr6xHO5NYRvjmJCaQwvTH/UaQUU/QF2Jg==
X-Gm-Gg: AZFdTZdmAeHci3BiUFsTSPuF8oQIZnXbj3z2mngnIecIT7dUfz0T9f304lwqjw9isEF
	mwEtYk2ZpAuvfkieKW3NXp0pPZvYa5R3qIjCHyLzmjbVCUnj8JzGDW17GgjH8LkVPo+uMJTvPcY
	wfRCIfPrwqsi0IyMZJCPZh3rl8dH9gccQXNVYloJr89Ku6cReDRmWFmUvDXEUBkopT9beJa6LZO
	tR4T5MK5gerOL0gT34mpFJ/l+wYchAMhft7D4NOHkzNeZqlh3bRmOeTwFJNFUmQjsnTlq0HnrxG
	yqHFVWP9cGbZXy5eKx8dScDbLzeQ3wvSEX46IgKamka8k4Z2lN9bx/MF+grla0GYHQRaCTB+EdH
	muN1N3ilJEyAZJAs5KWMj2V5wAliGq2b/OrJsnWk45/ZBo9rjFBCXZKcrf4UVG/TFsl/hKTYg6e
	qYtSaCijLqQx9TcYv8q3XtwiyJWR/p5OvR9wvcAuEC3PrIqg9OS9HYavZDAqphAyoORmIoAbxTm
	p90Vrtd4qVvZFXl5KwALpBm94GTp9GGFEsoap1KUhsg4UN6cVDh61FpLHDmaETmIS1a4dj3hHf6
	bXO+8LFTCxO0YT5biqy28xXxl4ufxySIqK46vjc5rwf0mwdUr69O3FeDPGKSIbx2BzTt08RW/O6
	9y9Qj5+DwnPQUqK/xvupSH/9+1u95OZ01+kLhXKACvZtgsapT6CQqyWbGNgtybRNaB8og5Zibmx
	40lewLhMkoKInJT5We+mole6M0TE03GkPRNXJUjOKFz68NMUVQXCxb5YQepY13YXBgIu899LBfS
	oGX4b1qRj8WFWMS2OWnFNMGzABxaJm9e2OVqZ8x+Y9zyYhxo/uBxKHDdNRLL/JWanxSv6In5ncO
	OBNnhXOoSudo5sMdgSTPI+cLuGe3MYy/dPTu6Cj/+udzWV7poEOwrxY=
X-Received: by 2002:a17:907:608d:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c59ea80edadmr329916766b.27.1798028481996;
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 4/7] wifi: ath12k: register the cooling devices without hwmon
Date: Wed, 23 Dec 2026 13:21:12 +0100
Message-ID: <9eb6225b9d454362d9b267fb2313f02ebf50e568.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

ath12k_thermal_register() returns before it does anything when the hwmon
core is not reachable, for example with a built-in ath12k and hwmon as a
module. The function also registers the cooling devices, which do not need
hwmon. Without them the thermal framework cannot throttle the radios.

Skip only the hwmon sensors.

Fixes: e12d2d3983ac ("wifi: ath12k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/thermal.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac15..55799afbc0769 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -229,6 +229,9 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 		goto unregister_cdev;
 	}
 
+	if (!IS_REACHABLE(CONFIG_HWMON))
+		return 0;
+
 	ar->thermal.hwmon_dev =
 		hwmon_device_register_with_groups(&ar->ah->hw->wiphy->dev,
 						  "ath12k_hwmon", ar,
@@ -260,8 +263,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 	if (!ar)
 		return;
 
-	hwmon_device_unregister(ar->thermal.hwmon_dev);
-	ar->thermal.hwmon_dev = NULL;
+	if (IS_REACHABLE(CONFIG_HWMON)) {
+		hwmon_device_unregister(ar->thermal.hwmon_dev);
+		ar->thermal.hwmon_dev = NULL;
+	}
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
@@ -275,9 +280,6 @@ int ath12k_thermal_register(struct ath12k_base *ab)
 {
 	int i, ret;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return 0;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		ret = ath12k_thermal_setup_radio(ab, i);
 		if (ret)
@@ -296,9 +298,6 @@ void ath12k_thermal_unregister(struct ath12k_base *ab)
 {
 	int i;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return;
-
 	for (i = 0; i < ab->num_radios; i++)
 		ath12k_thermal_cleanup_radio(ab, i);
 }
-- 
2.53.0


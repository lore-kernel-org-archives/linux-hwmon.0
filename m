Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574831;
	b=P7QYw18WKbAhaehYM4T/oCe0pVrWTephfVq2f0VRFFRZ+q41EKjQ1yWgy0P3M772G02B
	 zG8BeO8iSIJQ4MNgXaEWk28MvHYUgydE2icW22iTRVdXeqDdIGHxioSOj7zRSb2cT/7+/
	 ZRr0/TvEx1AHjvlz8QtFH/kx6g4cWH0cvPdd9hSKdq1UyT5D10Vhjm6Vw5E9FBmXSy6o5
	 EXnE7ThW1kJdl3zyqK+92UQmCiUTzzt4EpUMucYLOVIGqGqT9LWzX1yUEnIgQu1EsUFtr
	 juWobDQsthjzvMpiRruIDEpnmK7fu93MrSsqnQRVTqnXpDWe1j4XUiutbMEnw6nrHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
	b=BRiWnyRU7vS99GF0D475T8DWVBVLUM0ZebK+rEPwpzQguzBpAcPWYn9arGSdfmYX9Kuc
	 y5AsplVsdyFgbMpfc6YOgtN0xyQ7VRSnATqjRFXO7izQN0HZviXIG600nhg3WpG6dh7o9
	 qqUJt6xVQXjR6jbduEa8olqnBKD5m4fngQwc3WSstxiFqjH2iD0UO3QT1uHH69rAWtajd
	 yBo+yHYCxc4QoMOi679e5/N1ql3CJZMM2O7fQPhKYlegKfTyRYLDkRhgK/GcuTAc0IzSD
	 XvnXnhN89lG2Fe6nk3CSIBB6KsY87wDVMg8lH1IsYzhRevGk9Wo4sTM27m6y9M7Nqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWTwVS1F;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C073606A32F
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 06:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C073606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWTwVS1F
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso863759c88.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 22:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574830; x=1798179630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
        b=GWTwVS1FHjv9GponW6s6AyPBxqwItrGMXjh2vw7TgAVmXzNWQhw6e0fuY+i9r7bWlA
         nYQqmJm5L+VtQ4Am2w2rdQz6cN5tP8LM1fBbYipDW+WEPVbeu55qANh5u7YI77ZxX2gt
         h5krgB6GzXgb9HMzOt8QEhB0XQpZenlBKplugUhhtXKz0d1R6+SPaT3Br9IqGqZ+YUJP
         1vcjhMn7L7+0/fX0OSBfV2ZXfKhHf8Mb0Pl7nPjMP5TQJ4jFfjENwCtN0ZaZhg1XoEMG
         pdMi/JZ0GTjD/Mutd1Wx9DvIJ4kW1amLfRhQsI8ugGT7jtmmkuAZWho7s3Ge5C5HS773
         E3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574830; x=1798179630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
        b=oVyZRT4awwi+Ay8T/uHr1670mAqwgPCkfeiK0NKKDeng7Fkb2LfOXXJOeSvGAkerU1
         pz+TZSVj53/DPiqbXN9mend+EgveJ/RrwSoYvgsgl99kGadyM7VFZVue71wjyqTdLhj+
         IeLoQcEDUaQJcwIK0sP82ih7X5qFPZK7+6fnh1Y8lFKF5kpdtlPaiOiOv+MjzVQOiROy
         DPRMYZjVBUh/h+6RnRzQ8bm/OhHdLmajSkU9/Emb0Z9MdNW/gA79ihocpzOvj3Ef1jIK
         lHFBYSTKbdgA4AOzB7uIaQtBa5i9hQMgMM7EJ0c7a3szVHmVcsCmO+XBjef9jtOB4P3H
         teAA==
X-Forwarded-Encrypted: i=1; AL+hErEckSG4+kvFZBrdtYZTeesBCf1QllO/Gv8f8qBnDgZMRi0JqYY+bHX2p2DZ/NL1TQVIZwPJ7ZiZ79aufA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGF7DrkZ7j3YZ0LO99ba1ewM0jAPH5Xx2eCJFWuCh58dMrYp8pH
	rpo+jWe4/XrF2TwUeuMOseDIkModNjwPxahovS9ynpdVJuUkZ96u0Uzu
X-Gm-Gg: AZFdTZdnAgFv9j2mLx7K/IzKvWxIEhWjvb67jQSb4QbxQXC07ts2vIB2z38hm+19fCS
	IiTB7z1QJT6JEvDm9oD5DcjkzJJhxoMWmUT2KAFRz9yXxpOnB6YrG+1o/0y7M/EsnYVKh/3iLRA
	qI2Puw0GxMaWVoUT4IxvKDI9h8FIu6jaycOtjQcocjF5nMoMz7Mktv43aZcqACXmSZl53c2Z/TR
	I53JQgwwcxaRAdmLiEYu8PcmvSQLs/eEn4rjHE+g7rsNiOn9KmEn/Aomj1ZB8/jHuggR6NHwqf/
	hqyRqEIk/4KNr41jdzJDVP2mhSyHFAQuBWLROxJOEEFz4ihgR5FAHAY+MuXRw2V3B5CUYow7Xmu
	qMQPlI3nsykULCj+tx7TOAhDq40z30bqjeWiGVII1cVf+nsPDnYdrA97tmO6Nm0cucqr60/gXVB
	O64gBGfdbQFzIh8qvMx0A6LU5TnVT1UonVZR1owqNAPY6YOc4aoQ5cX4uTrLbyryn1zbDWU94Bi
	grnorcQhO5whUD7vvq29c7FUCOVmUq3+owtKp3sRA/1dJPXSg/1AxRVZb3GN8xHopzv6m/vVfx5
	1GP5uLKFBWP2m+ATHiQA7ta1CQk9QIoI/MBj9fXMoqz8zA==
X-Received: by 2002:a05:7300:1484:b0:387:5be7:7a7 with SMTP id 5a478bee46e88-38a725c6f70mr5516362eec.12.1797574830455;
        Thu, 17 Dec 2026 22:20:30 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:30 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-pm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] power: supply: core: Interpolate the last interval in power_supply_vbat2ri()
Date: Fri, 18 Dec 2026 14:20:03 +0800
Message-ID: <20261218062003.2728167-3-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218062003.2728167-1-li.richking@gmail.com>
References: <20261218062003.2728167-1-li.richking@gmail.com>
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

Commit 093d27bb6f2d ("power: supply: core: Fix boundary conditions in
interpolation") fixed the descending lookup loop in
power_supply_temp2resist_simple() and power_supply_ocv2cap_simple(),
which stopped at table_len - 1 and clamped the entire final interval to
the last row.

power_supply_vbat2ri() still has the same loop bound. Any voltage in
(vbat2ri[table_len - 1].vbat_uv, vbat2ri[table_len - 2].vbat_uv],
including the upper endpoint of the last segment, terminates at
i = table_len - 1, sets high = low = table_len - 1 and returns the last
row without interpolating. On the Samsung EB585157LU charging table,
3.65 V returns 565000 uOhm instead of 534500 uOhm between 3.7 V
(504000 uOhm) and 3.6 V (565000 uOhm).

Search through table_len, clamp at both ends and keep using
fixp_linear_interpolate().

LLM tooling assisted with the table audit, KUnit test sweep and patch
drafting.

Fixes: e9e7d165b4b0 ("power: supply: Support VBAT-to-Ri lookup tables")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- Keep calling fixp_linear_interpolate() instead of open-coding 64-bit
  interpolation locally (Linus Walleij).
- Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

 drivers/power/supply/power_supply_core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..e250a989fe88 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1214,17 +1214,21 @@ int power_supply_vbat2ri(struct power_supply_battery_info *info,
 			return info->factory_internal_resistance_uohm;
 	}
 
-	/* Break loop at table_len - 1 because that is the highest index */
-	for (i = 0; i < table_len - 1; i++)
+	for (i = 0; i < table_len; i++)
 		if (vbat_uv > vbat2ri[i].vbat_uv)
 			break;
 
 	/* The library function will deal with high == low */
-	if ((i == 0) || (i == (table_len - 1)))
-		high = i;
-	else
+	if (i == 0) {
+		low = 0;
+		high = 0;
+	} else if (i == table_len) {
+		low = table_len - 1;
+		high = table_len - 1;
+	} else {
+		low = i;
 		high = i - 1;
-	low = i;
+	}
 
 	return fixp_linear_interpolate(vbat2ri[low].vbat_uv,
 				       vbat2ri[low].ri_uohm,
-- 
2.43.0


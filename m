Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332772;
	b=VLnbQjZWefCBZEAcXMtikL1+aOPVge01YFW6zZ04pUkUjx/kdj+Vn3QifO73CBD5OHrh
	 zgRoPhTU/zka+Bmtd8PufhBxHqL2dU3NdqyRmpdcpqHwp3GQUCyaRNNMWzUmE+UvweiY/
	 2nO0TDTyPlRuI2gX9V2DIxuOG9pF+UvhdKLMlTSzVrB6gtKoipwIZySu3U5cMFKzz4Bgx
	 tXiorAxo1bs0XVtE0C1XJ7umXilheH3+VUo4qUIrLuHuZOn2Qc+AXRcYEVDRNQwPMhET/
	 +inJsbDoNX37Yl7ITIjamLVBzonM6tniv6sRp0nOCoDryhgbkMKoQWjHRybINSh8g6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=+1zH7b7kuTCRAdGFzoJ44R1cOJY9Q3MnR3fGHj80fi8=;
	b=GmnTGZnz/eA/zpE+7Th+nYF/myPxpGPgxRDkwM08NlAlVa57HPSQaaI0LkudlD5GmqxG
	 TObFEFxy3M1naO+Uab2MO3afwY/2GEEOS/M8Vu6iR3ozF6PFmdbC1drDuLI1Bok16vXgo
	 8MXgqjXHA/KEwiA2yZm9yRbRuIFoV0UiEuHOkUVeReMQTwo8WlCa75NmTM5qmQkGtAElu
	 um+j9g7YNUMjmkvwp1umV4VJUtI/Xla7DlnA7Uk5JFBBZYCJm7ap9xdbyb9Db8Z4pzO9W
	 MyLXp+yqzfVDSdZl9m9zDim+0vNSIw1Ck84dFDPAKNz2w7PTR8bCef2QBeZ06TPVBCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ibptRcub;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AD8606A68A
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 11:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AD8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ibptRcub
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so5231025e9.0
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 03:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332769; x=1797937569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+1zH7b7kuTCRAdGFzoJ44R1cOJY9Q3MnR3fGHj80fi8=;
        b=ibptRcubm+KHe0gLb4K+44L3SaPYHe9sK1gTvxueYzL6gFfg8m6rYdP1Li0TO8bZyb
         ePkc6mL2MJIr/SIJ2ERkZufcZt2d2fCmf0p+a5FZKs1PJnNCFHzOGgQ9CWXRo9iOP/bC
         ybQKsUtfEe+9PBGXzGd1pQxpDL7MtBFHrTIWym/dGojwICBXHagJkiYSrH4EfNsnAYvL
         zsb+Q9TUODoCf7eGna3PKjLN7ZOi5UuK7c4uGm2OxqvaaFh4rqfaxzR9rchZACHA/Dq6
         krV/K+3aqXgGw99qw/O+nVM0e8v2CMIhggGhwnCpX+Ikf3UMN6hqkRSTV+TtuqrjNenU
         8ilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332769; x=1797937569;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1zH7b7kuTCRAdGFzoJ44R1cOJY9Q3MnR3fGHj80fi8=;
        b=qS0bzGY4fKkjzHLeFvJqzLRlQYCjnkLlM9WnhR+gSsB3zphbR5X0+OhLiPDvdkJMNo
         hszEXnRAUwI8KoMm6jaY2DBImn3pbwtYWRiHp67vZAt9tHR1YTrOr8Iqu5d9WJsqcrKU
         DrjN/7WePGmGeQIwttVVeK8ieVPMO+k7ibeSP9aAW0KfVt4kZRse+PxbeG9t5z/Brv41
         P8MqX7mP40IzbeZ5mtUOQPH+DttcwHCx53J0Ao+qQfsJrbORd0gKO2byxgPl6RggH9wo
         YCH3Hgf2mFaNPRdQ6ZzUpwfW8q81c9TCGIYeGCLvF5O+sV21XnNIc8qdCbUGELeYa+bt
         160Q==
X-Forwarded-Encrypted: i=1; AL+hErGaniZk4Ctr+4d2vW0wqLWokCAh/a7K3ezOiyMvUqBcL4lma+d/Evw4whc/NBGzzaMc1uivMTFG8+Bi3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z87ReHNu9hq4IMcSfrCAAhVVHYD84kRoeZb3VqTehc54Sxo2M+m
	7rT8CZK+OYxdlXFS8bV2Dg0T0j/BrH2ec511PT+rIx304NeWDqdlN6jFyLKVIsRnfj0=
X-Gm-Gg: AZFdTZdm4ZAwL1nIZ246L5nN4Lb3YesxbSq0t33G9DEHTSJjjwPKp4JQok2LIE9NKXz
	wGZ4vAlAedhR1Ka2V1C/+qnaV9nWyTUnWK43vJIBbgcf303fzxwDNYJL4CglnLMjxxekPI8SwF7
	f2tPqwusd46yTKBhT48H/Mp/Ixf7MZ2I3EgbzxtS36OsBa2p9kfap3ecKvUgh+IqXbjj5rrPV18
	sEuGkoghpSTAQssvXRtR+uJEC682UvriTYK9xt59rl5QAjHXxLvNKUNt+AyXUf2Nnl4ngf34GVy
	BG1M/D3vcQcWQpGo9GfphhI+2Ytf5Y4KAl24IvMqtgQIFCp2BD9t8iGZ51X0ijMMNj3pDgbycYn
	RK17lGMzhTrCaDCYRGB8Z+PJoIZdjG2gzBjpOp7MIShjEwVs3YFv2HNdQy7XTKy5OP51OGYWdJN
	Amf8DQo913oWtO/06mhjz0KajzN9Bu7ov7C8hyBDh9RJD6mUhN3itZErU19Lz74tnq6Yf4eeCPN
	FQoSYlzcEaSQt8qb2sfey3o+0jZcC0kBDIr6VrGIwwxSHTDyphltDxZ1d5Vfi3KCNT2b3XCsNEC
	Ggn2/7aO1mgG0+ByigBpLxkRSe1BMbVVrn8ALOvYUmKvs4rBYGv6/nGP7luzBGRJEo8Br+f2dQI
	2I957nPdCX3lNFLy+eMckV0uNfvjmQQ7ZWoRNaA==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr168861045e9.34.1797332769014;
        Tue, 15 Dec 2026 03:06:09 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm49600445e9.4.2026.12.15.03.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:06:08 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 9/9] hwmon: (asus_rog_ryujin) Benefit from pointer typed driver_data in hid_device_id
Date: Tue, 15 Dec 2026 12:05:10 +0100
Message-ID:  <2a4086d0b70f1e9bf111802ce7d33e082b61b17d.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2434; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=O/vXGhKrAtIWikGOW3LHzEw2l339Xm/t521FPx7tWVo=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR788kg2pM+/Yt/OALLuKgqrF7rwHjaOcxWUR N/dpQMwA/2JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe/AAKCRCPgPtYfRL+ ToCeCACk6ely2kYXFQ/M4Y9fclGrI+NvvvRWoN4T2dubEH1An1k5WP1WuviXM/OybRvLdWiBCQt uqjYlhhUTtmiGCR2pYVjX0kjwsElZJyPNDva3d6beXdwYkVPvDEDpRcfRUlK0TzXeU4vHMEFC6c 9e8Yw5slnvKWq3SPnP9zeNY9SmSdCENCFni/OwAPg+iZRytSdlcyf5c5xd4mCB6fpxDv6M0rFZz M2gzkC7zvfkTNW6Fu/xaNeI3aFa+ICJqyypMUyyoI06n7M6zXcZsfJKiatqB3zu2DkYY7O3vxUQ lWplf+l/BapijxqyndiIlEdbPX2pjEamkBZgdeEWEdwoJhPA
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With using .driver_data_ptr instead of .driver_data several explicit
casts can be dropped. Do that. Note that with

	priv->info = id->driver_data_ptr;

instead of

	priv->info = (const struct rog_ryujin_device_info *)id->driver_data;

the constness of .driver_data_ptr is checked by the compiler without the
explicit cast.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/asus_rog_ryujin.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/hwmon/asus_rog_ryujin.c b/drivers/hwmon/asus_rog_ryujin.c
index e9722c2dec63..ae53e7583001 100644
--- a/drivers/hwmon/asus_rog_ryujin.c
+++ b/drivers/hwmon/asus_rog_ryujin.c
@@ -696,7 +696,7 @@ static int rog_ryujin_probe(struct hid_device *hdev, const struct hid_device_id
 	struct rog_ryujin_data *priv;
 	int ret;
 
-	if (!id->driver_data)
+	if (!id->driver_data_ptr)
 		return -EINVAL;
 
 	priv = devm_kzalloc_obj(&hdev->dev, *priv);
@@ -704,7 +704,7 @@ static int rog_ryujin_probe(struct hid_device *hdev, const struct hid_device_id
 		return -ENOMEM;
 
 	priv->hdev = hdev;
-	priv->info = (const struct rog_ryujin_device_info *)id->driver_data;
+	priv->info = id->driver_data_ptr;
 	hid_set_drvdata(hdev, priv);
 
 	/*
@@ -789,15 +789,15 @@ static void rog_ryujin_remove(struct hid_device *hdev)
 
 static const struct hid_device_id rog_ryujin_table[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_AIO),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_ii_360_info },
+	  .driver_data_ptr = &rog_ryujin_ii_360_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EXTREME),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EVA),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_WHITE),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ }
 };
 
-- 
2.53.0


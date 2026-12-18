Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577324;
	b=jc9RyaEbRz6OphWyMnXFFBasC6A5zWdYJs0aQChiEm+bzIYp68Y+o00yGHwDSjdeYCkq
	 fC4/BbB+hnSqnC1tjqu8PSFuEoJ9Gzds8d8zsRE74qLsNrOHBdX6tqfVjvTaUrH0VnY7s
	 4usRlVTzxsSd0VWY2fpFs5BD9h/5RHpCCeXoHsPqxe/hfrx2U6wSsSrOibYvNoRdlyvXv
	 CSPA8ZKINDJtn1sToLwmkXHDXhGNlpAmjVjxlwoU6eWbJ0suih/Z6XGvkxJDkhHdR0UFs
	 bN3H2Ud47PKPQbFmD45IYjUhrNFDcOvtCbo7SxVM9gmFLthx1esu/SmhjgVTwQiyb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=S05JgHAk5a96/Tp9x/jh/qkeziAE8eXbOUJO/ukPnkE=;
	b=vmgq6K7OqQrUNL57GyN6yQEjj7TVrUey9nJK2h3GJBhhqAB0nysVgKVWu9G5k/hx2hW4
	 aY24U5/0El2/j8WQh0kRqOICEPg7/It8MS+tXM5rropwzHTO3sRynYhBeYt45lddIHagI
	 LGxpsNQdVUjg6NB2FCKdBIbN895zQaVERTO9eDJ6dUAXHFF1LJg/k6QYLTRbU1yrIjcVy
	 u/+eXlVExVulKmp1TfNz9RYkH9l5Zz823zFSYdjCX3b8jvZQiULtgbYnJT3oXEdW6QAR/
	 oM4gyi9ztGwZ7/flsQ0LYmZKQCbjj2Q3g6y+RygJozegFmP/zFcw1bp32RPzSbjJk7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fSBrneF8;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A496C606A331
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A496C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fSBrneF8
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4db3db8687fso2570231b6e.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 23:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797577322; x=1798182122; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S05JgHAk5a96/Tp9x/jh/qkeziAE8eXbOUJO/ukPnkE=;
        b=fSBrneF8Wj019isF4PLvQ0H1BCUi197Bm+4ysTeBYrK8CBOkh2S3pP0PuLWjYeQW/f
         MUTlnft5QpSZzX6sC4l0FVpEs3H/KOj00AqG4z9YkzwcawBP/XFxms2TGXblrR4oVMnr
         lVYlV+2jBucjy9BX2Y7YfdKla9JyQ8pXVdpEZ+ug6eO7i3WwOgkYwD4I7CZjpLrYw3YL
         JrZGSwCiGR+9wbTOJ1WqfHIQURps+N8anrLcjTHkeUxruRuUXcuhc+6oHKd/oiS+fxL9
         mjVqZbY2cRimNZksJ5v3x16modSgiFm47BcswkmnPDvxjXRhp6VYU020yGyYHrpV/ByL
         nz5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577322; x=1798182122;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S05JgHAk5a96/Tp9x/jh/qkeziAE8eXbOUJO/ukPnkE=;
        b=x4jF7bTdDvB0iG49a3iG/xGl3ATcf0g4BZqJ1stDXkipMqGiMoj4tIYqYIF/WmXO/c
         xtu+7cfuu2AYkuj0gnvfM8+J6Fb43cqkOjPIBCsFUKVJueZTzYy61KTs+OEzXgmfFMBd
         8PJURsRV+h1TNDv0FBLh4evUp4xdnPIyQc4AG+qPupw4RAcraMWcXHVV7ZyxHoupOjux
         vkbxIPtobDWhNkk+Fs46YlebHrqRCRHpLNlGwQH18bXTMrs8+7PQEXsgQbtF0vhVkNgP
         R0qfmeKEJg9R0F91Xbi0vL8PSw62+pS1R6B6v7eQ5inWMDt7Dwrqrjxrjwoc5SMLDUB5
         bbVA==
X-Forwarded-Encrypted: i=1; AL+hErE45HQ6+Ylu/gZXFflqHCoion3ZvZf07lq2rtpSHJ222uQnmU7SbVJRsZmZX9EWZvqkCugr9YnK08w3IA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoKEUqPVZlSKi/3ikQbjcv+RmqCwo+dYEMkBhYHQjKwKSE63AU
	BtNts5pJ5H+oiRZusFohwGVvXQc05lTYp3jXBwsjDHRKnqmMOoHVayBq3XzQOnQOOuPZssd+SjW
	ofA==
X-Received: from iljp9.prod.google.com ([2002:a05:6e02:1049:b0:522:8039:f8b4])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:301e:b0:4f3:6c2b:5f22
 with SMTP id 5614622812f47-58272ba1da4mr3401216b6e.29.1797577322265; Thu, 17
 Dec 2026 23:02:02 -0800 (PST)
Date: Fri, 18 Dec 2026 07:01:48 +0000
In-Reply-To: <cover.1797575971.git.akorn@google.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797575971.git.akorn@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9379cf4ea5be5e777fb860a724445a9c13ebcad7.1797575972.git.akorn@google.com>
Subject: [PATCH 2/3] hwmon: (fsp-3y) Mark pages as virtual and route all ops
 via set_page()
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

fsp-3y maps logical pages to non-contiguous hardware PMBUS_PAGE values
(0x00, 0x10, 0x11, 0x20), caches the active page in fsp3y_data->page,
and waits 20 to 30 ms after switching pages in its own set_page() helper
because these PSUs return stale values during that settling window.

Mark all fsp3y_info pages with PMBUS_PAGE_VIRTUAL so pmbus_core does not
issue unmapped, undelayed PMBUS_PAGE writes via pmbus_set_page() behind
the driver's page cache. Also implement read_block_data, write_byte,
write_byte_data, and write_word_data wrappers that call set_page() first
so fallback paths in pmbus_core (such as fault clearing, STATUS_CML W1C,
and debugfs block reads) always select the mapped hardware page and
keep fsp3y_data->page synchronized.

Translate -ENODATA from i2c_smbus_write_byte_data() in set_page() to
-EIO so a failed page switch cannot trigger the _pmbus_*() -ENODATA
fallback and execute the transfer on a stale page.

Fixes: 1734b4135a62 ("hwmon: Add driver for fsp-3y PSUs and PDUs")

This patch and commit message were drafted with assistance from Gemini.

Signed-off-by: Arthur Korn <akorn@google.com>
---
 drivers/hwmon/pmbus/fsp-3y.c | 68 ++++++++++++++++++++++++++++++++----
 1 file changed, 62 insertions(+), 6 deletions(-)

diff --git a/drivers/hwmon/pmbus/fsp-3y.c b/drivers/hwmon/pmbus/fsp-3y.c
index acce713a1..27f1ecfae 100644
--- a/drivers/hwmon/pmbus/fsp-3y.c
+++ b/drivers/hwmon/pmbus/fsp-3y.c
@@ -86,7 +86,7 @@ static int set_page(struct i2c_client *client, int page_log)
 	if (data->page != page_real) {
 		rv = i2c_smbus_write_byte_data(client, PMBUS_PAGE, page_real);
 		if (rv < 0)
-			return rv;
+			return rv == -ENODATA ? -EIO : rv;
 
 		data->page = page_real;
 
@@ -169,6 +169,53 @@ static int fsp3y_read_word_data(struct i2c_client *client, int page, int phase,
 	return rv;
 }
 
+static int fsp3y_read_block_data(struct i2c_client *client, int page, u8 reg,
+				 char *data_buf)
+{
+	int rv;
+
+	rv = set_page(client, page);
+	if (rv < 0)
+		return rv;
+
+	return pmbus_read_smbus_i2c_block_data(client, reg, data_buf);
+}
+
+static int fsp3y_write_byte(struct i2c_client *client, int page, u8 value)
+{
+	int rv;
+
+	rv = set_page(client, page);
+	if (rv < 0)
+		return rv;
+
+	return i2c_smbus_write_byte(client, value);
+}
+
+static int fsp3y_write_byte_data(struct i2c_client *client, int page, int reg,
+				 u8 byte)
+{
+	int rv;
+
+	rv = set_page(client, page);
+	if (rv < 0)
+		return rv;
+
+	return i2c_smbus_write_byte_data(client, reg, byte);
+}
+
+static int fsp3y_write_word_data(struct i2c_client *client, int page, int reg,
+				 u16 word)
+{
+	int rv;
+
+	rv = set_page(client, page);
+	if (rv < 0)
+		return rv;
+
+	return i2c_smbus_write_word_data(client, reg, word);
+}
+
 static struct pmbus_driver_info fsp3y_info[] = {
 	[ym2151e] = {
 		.pages = 2,
@@ -177,26 +224,35 @@ static struct pmbus_driver_info fsp3y_info[] = {
 			PMBUS_HAVE_PIN | PMBUS_HAVE_POUT  |
 			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 |
 			PMBUS_HAVE_VIN | PMBUS_HAVE_IIN |
-			PMBUS_HAVE_FAN12,
+			PMBUS_HAVE_FAN12 | PMBUS_PAGE_VIRTUAL,
 		.func[YM2151_PAGE_5VSB_LOG] =
-			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT,
+			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT | PMBUS_PAGE_VIRTUAL,
 		.read_word_data = fsp3y_read_word_data,
 		.read_byte_data = fsp3y_read_byte_data,
+		.read_block_data = fsp3y_read_block_data,
+		.write_byte = fsp3y_write_byte,
+		.write_byte_data = fsp3y_write_byte_data,
+		.write_word_data = fsp3y_write_word_data,
 	},
 	[yh5151e] = {
 		.pages = 3,
 		.func[YH5151E_PAGE_12V_LOG] =
 			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
 			PMBUS_HAVE_POUT  |
-			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3,
+			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3 |
+			PMBUS_PAGE_VIRTUAL,
 		.func[YH5151E_PAGE_5V_LOG] =
 			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
-			PMBUS_HAVE_POUT,
+			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
 		.func[YH5151E_PAGE_3V3_LOG] =
 			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
-			PMBUS_HAVE_POUT,
+			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
 		.read_word_data = fsp3y_read_word_data,
 		.read_byte_data = fsp3y_read_byte_data,
+		.read_block_data = fsp3y_read_block_data,
+		.write_byte = fsp3y_write_byte,
+		.write_byte_data = fsp3y_write_byte_data,
+		.write_word_data = fsp3y_write_word_data,
 	}
 };
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


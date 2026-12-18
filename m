Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577326;
	b=oLCMyo7ydlLeyEkl2MN2DRCu5t5iqaWvh2q7vp+kF67XJzNtBS69PwcnXv05rwV9HQyd
	 EEHeHqgQt3Cjk7dMSAJtmaHZtssSTdThZVclKSaqIdm4LcaR0ovGNb1Z28we4ysrde1UD
	 8+t8wc56A4E78cLUlti1ds/SuMXY6EqCJtBNhXJB75JXX6nAoRqXI5twVY8mAOjuYXnWq
	 RPAlzF9PMCYYhDNntAFaDQ9Lv8BMmw4lyJNuD6tjSbMKduemBqDEp81g/IuYRhMsU5zy5
	 m5tIgFz4IM8CleSgjKFZ4JWIQHfgEptdG69gJFWsiR7TfwJzexUr36grupM8uFWpWVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aDufJkGHltXhx0C51R5HKHKKLDOYfZLTdjBuWgTl14A=;
	b=D5SR6MV3BBip1gmUVS8K/85ZCpu+suRp/i63jG1mHWLHe6RQyxe0Em4IfsTZpaevCPwz
	 0qaQD3hnzlFwyW1IXjsRkMhU4mTUyjNyQDHfMsY6EzeVxiHyn0wHh9M/V9vK6Z8pdPGC7
	 WbWmu81vE65WQbcaozEiEYqmj4gqjVoprqxN/JKQChwHXxf0WFAbCVAAP1Gz7adt+rZuw
	 7VzW29bMcFXOrC65p5L2yZ9+3xUZj6Ng1/TkyXFMQpVCvuKh64dhLN/mAWjMK+EUGJaxK
	 uoFjbYodTsmdUBRKZC37wYT/bzWpF3C9sB/uVQggh/cS0w2rz46c1OI/aYTAYRs9MlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Elz0FjYy;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A12606A336
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A12606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Elz0FjYy
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so1984520a12.1
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 23:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797577325; x=1798182125; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDufJkGHltXhx0C51R5HKHKKLDOYfZLTdjBuWgTl14A=;
        b=Elz0FjYy+/zzytryEe8P3RdJ+kYA/zioXQmUytLnlj9UmsGZx1MZo00CnJeAftGGbR
         3vYYsN0ZP16Dgu0qyBb1tkW5JNyr+tvqYueekwAv2HQtzqWEmAplPxOWKe1d9mEziFVq
         5lpgTEuLXB1eRFG9PkABmsDpsxwgxgo9V1JQ4Yc5rKuzsBmGZ3LDZzWTvJG9QaUV+4hG
         NtgZqJiKq4xY87EYDgjAaqpPsRfU9tJz96mySwfilMOUnLfbGU45nsfgEwZIkouXzQHt
         wINTkQVXzUVcO4YiGf5bgZAFD5RBJ4OR/EYL4iCVIhf9VqbOspjYgfOlXnOdpvvgTrDT
         uikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577325; x=1798182125;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDufJkGHltXhx0C51R5HKHKKLDOYfZLTdjBuWgTl14A=;
        b=ezRBSSzduPlgiSTzrXnXPkZjrPpDepZIO2MoqCGEsIen0nYwfrXcSTPO7SCm7rbtLo
         HDBydzCvs9YUxyqxKludV6GC+qdAwJguGICEJyMbnMmElAQrlKDi02dX1xwU5sGVl+07
         tiGbc+P+CmXvPq+0PjT4r25DJ4u9J7D6HdAJC0oRsSmHIN3P25wYPYLopTGUSGMUwDzs
         p/gBhQBLz+sQ0XdQK7KoVM9gMdX21/3AMJPVzDBjmANUxc+vEk/8t1JR68OZQfmfHI9I
         4mpGvwPGw385rOPQey/FK9KD9DYEaleTYU2B0tQdL/xGw3noF4NvyB53Gl4JOJJey4m3
         eXPw==
X-Forwarded-Encrypted: i=1; AL+hErEvAw7dNlpasjPV1uVJGm2gzqVjH66UdQJgzSgNthGOdFNFQTOi4TWMFteDT2xjgEeyWYHaYG9HEKdeLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuG5japHYPMORkKFZAbHFH8kpQVtqYMX9+frHjzHwIeF9b6kHB
	+CXZ0xh/nMJTam/VWWa3dAyxfOTocLo47IzArLaSrEzCI8WLiwOFwn8EZlpcveX0lJDKEINTLu8
	zkA==
X-Received: from pfmy2.prod.google.com ([2002:aa7:8042:0:b0:8c5:614:d2c8])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:4c15:b0:8e0:be00:fe5e
 with SMTP id d2e1a72fcca58-8f210634269mr3049760b3a.1.1797577324821; Thu, 17
 Dec 2026 23:02:04 -0800 (PST)
Date: Fri, 18 Dec 2026 07:01:49 +0000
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
Message-ID: <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
Subject: [PATCH 3/3] hwmon: (pmbus/core) Select page 0 before reading
 registers on probe
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

pmbus_do_probe() initializes data->currpage to -1 and calls
pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD (or
PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION directly
before pmbus_set_page() is ever invoked.

Per PMBus Part II section 11.10, each page may offer the full range of
PMBus commands, and manufacturers may also use additional pages for
vendor-specific registers. If firmware or a previous driver leaves a
device on a non-zero or vendor-specific page (for example 0x80), those
initial probe reads can fail (causing probe to return -ENODEV) or latch
PMBUS_WRITE_PROTECTED chip-wide from an unexpected page. Several chip
drivers (such as bel-pfe and pxe1610) already work around this by
writing PMBUS_PAGE = 0 before calling pmbus_do_probe().

Extract PMBUS_CAPABILITY / PEC detection into pmbus_init_pec() (also
ignoring 0xff, which is invalid per PMBus Part II Table 7 and matches
the PMBUS_REVISION check) and call pmbus_set_page(client, 0, 0xff) when
info->pages is non-zero right after it, before reading status, write
protect, or revision registers. Running after PEC detection ensures
chips that require PEC on SMBus writes do not reject PMBUS_PAGE with a
packet error (which pmbus_clear_cml_fault() does not clear). If a bogus
non-0xff byte on the prior page falsely enabled I2C_CLIENT_PEC and
pmbus_set_page() fails with -EBADMSG on readback, clear I2C_CLIENT_PEC
and retry pmbus_set_page(). Once pmbus_set_page() actually selects
page 0 (data->currpage == 0), re-run pmbus_init_pec() if I2C_CLIENT_PEC
is still clear and PMBUS_NO_CAPABILITY is unset, in case
PMBUS_CAPABILITY was unavailable or returned a bogus byte on the prior
page.

Using pmbus_set_page() ensures that:
- single-page devices without PMBUS_FORCE_PAGE_CHANGE are not issued a
  PMBUS_PAGE write (avoiding NACK or STATUS_CML invalid-command faults),
- devices with PMBUS_PAGE_VIRTUAL on page 0 are left untouched, and
- drivers that discover info->pages later in ->identify() (such as
  generic pmbus, which enters with info->pages == 0) are unaffected.

Other errors from this initial pmbus_set_page() call are ignored so that
devices with WRITE_PROTECT set to PB_WP_ALL (0x80, which disables all
writes except WRITE_PROTECT per PMBus Part II section 11.1) can still
reach pmbus_init_wp(); data->currpage remains -1 on failure, and an
unresponsive device still fails the status register check below.

This patch and commit message were drafted with assistance from Gemini.

Signed-off-by: Arthur Korn <akorn@google.com>
---
 drivers/hwmon/pmbus/pmbus_core.c | 42 ++++++++++++++++++++++++++------
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index b7f2f0183..4289f21cc 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -3033,6 +3033,19 @@ static void pmbus_init_wp(struct i2c_client *client, struct pmbus_data *data)
 	}
 }
 
+static void pmbus_init_pec(struct i2c_client *client)
+{
+	int ret;
+
+	pmbus_wait(client);
+	ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
+	pmbus_update_ts(client, 0);
+
+	if (ret >= 0 && ret != 0xff && (ret & PB_CAPABILITY_ERROR_CHECK) &&
+	    i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
+		client->flags |= I2C_CLIENT_PEC;
+}
+
 static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
 			     struct pmbus_driver_info *info)
 {
@@ -3046,15 +3059,30 @@ static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
 	client->flags &= ~I2C_CLIENT_PEC;
 
 	/* Enable PEC if the controller and bus supports it */
-	if (!(data->flags & PMBUS_NO_CAPABILITY)) {
-		pmbus_wait(client);
-		ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
-		pmbus_update_ts(client, 0);
+	if (!(data->flags & PMBUS_NO_CAPABILITY))
+		pmbus_init_pec(client);
 
-		if (ret >= 0 && (ret & PB_CAPABILITY_ERROR_CHECK)) {
-			if (i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
-				client->flags |= I2C_CLIENT_PEC;
+	/*
+	 * Select page 0 before reading status, write protect, or revision
+	 * registers, as a device may be left on a non-zero or vendor-specific
+	 * page prior to probe. Do this after PEC detection so chips that
+	 * enforce PEC on writes do not reject PMBUS_PAGE with a packet error.
+	 * If a bogus non-0xff byte on the prior page falsely enabled PEC,
+	 * clear it on -EBADMSG and retry. Ignore other errors here (for
+	 * example if PB_WP_ALL is set before pmbus_init_wp() runs);
+	 * data->currpage remains -1 and an unresponsive device will still
+	 * fail the status register check below.
+	 */
+	if (info->pages) {
+		ret = pmbus_set_page(client, 0, 0xff);
+		if (ret == -EBADMSG && (client->flags & I2C_CLIENT_PEC)) {
+			client->flags &= ~I2C_CLIENT_PEC;
+			pmbus_set_page(client, 0, 0xff);
 		}
+		if (!(data->flags & PMBUS_NO_CAPABILITY) &&
+		    !(client->flags & I2C_CLIENT_PEC) &&
+		    data->currpage == 0)
+			pmbus_init_pec(client);
 	}
 
 	/*
-- 
2.98.0.rc1.299.g237ac43ce3-goog


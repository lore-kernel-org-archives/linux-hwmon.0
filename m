Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646489;
	b=j84xYbog99Q3ll0FrEt3sFAm/Fuj9BDtfG07AMD4hIlZjRRdSL+OtVQjsESGVHRhNKcC
	 6yofNllQNMbeIPCA56dYnLY1cLrzkBjti7hyVG8470fbQ0MTlO0rc0kP84heKXN1DiGh7
	 kX1WiODac9bYX5rcA7UczQxXFs1S26Hm270HWqmgEf48o1yDgEAEYTaNOMXf0C7G6LBUY
	 l74GIGb5lj0nep3Q5OUAih4AxKvgm00NAO5Cw2Dh/maKOA4fdioh7sN/H/GG2T4T6Cz/N
	 LxIRrmPYCAGlKT5eAKTD5caYdytnAPcHVn6AEOU4SYqlP5jUjt04a9stISMJSSn0amg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=S/KFmURJyesiK682iFa5bZyfvpc4pDlcHNYS3jrYlIs=;
	b=Q5DqCIUd/BG6QSSQWIYtZVS0ehP+WetWCOjH7t08VpbY3b1AbZ1jAeDcby19Z3TJ4W3a
	 J/Sy94CSxDkyh8ZBXkj7TL5T1NEgHEZmBif9HlMmz5JK/JYA1Knh6cSUFsvjiSB/J/PPb
	 JB7p8Y9xVFyaHpfufGUQJbnXXOcrI+6+DHW5jKYxjg3zCTm991B609mgnb0fmj3fubPc+
	 R9TPisTPBjYevlYFjtEzPrFwC5XwmvrMItMXxQm0iQ9NV4vsdcIlbZo9jgCXD2BDmSm3K
	 XsnpIwlaD1Eak9mGE6vqg63MFJ8fxZXaDJsw2FTZiAVg1RiqqboID/jOfUoey+jITzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oPugwZBS;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AC4606A337
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 02:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AC4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oPugwZBS
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so42828835ad.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 18:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797646488; x=1798251288; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/KFmURJyesiK682iFa5bZyfvpc4pDlcHNYS3jrYlIs=;
        b=oPugwZBSImdusxGnJyrtTld+1s7FR4pe9Em0Z4C6V0dXmGOQoJvxXkKV6woAjgFJwF
         cnMyLg8h/usoGQZR/FhXES/4DVyfLQWBwFRROsC07ci7QW+6gi4ppN75xUroqN0e3Fo7
         gReAXxe41EMVeiX69rGXjPF1BNS8hEuKLUOcgwTlydj2bH5ae1uQYavKeZ9Im8x3VKR9
         q+2TGB7NCta2b+ty8yKNuk/xuAm75HUEwS6nhHcB6E6fU+cGP7QC/rM173Akk1pU4O5q
         WCXfZYA/N39IFxTnz4lidGA8xIRztAh23ALlmtpN19SPDfkVI0gwcFrnbcKA7ZIKRGyo
         HJ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646488; x=1798251288;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/KFmURJyesiK682iFa5bZyfvpc4pDlcHNYS3jrYlIs=;
        b=XfpQRRR/jBYF9DeE/UffgVLW+AL2mFqOJRz3XmkqbLAWJvclp6aF3X6LM+hNo3D71T
         6mzbdBMCpM18AOGKzWH1OCz2Jke3Ef6mXE3jFKzVDUn5wVfgTdWr2gobBvngcwSfZW2Q
         H+ojaJ4+VigcOACIuO87uB/bEvAWgO5rxykhMq47+dlBIqNHPn9Vp8Avmzk/k88INj/O
         vqOlt6V4u0Ga1FmHNClR0kl5gssfApPjJ2724OB3QPASoJbwbLdo02cGQlufBrkw2vBD
         aNRr953/7jG0A3eCs4zrZKuRlxjirePKXzZODiG7YLXLr359OoI7wItGn0BFzJHv5jWb
         mUow==
X-Forwarded-Encrypted: i=1; AL+hErHqZngFFT9kU5pn3ggbyNFv0158XDXW7G42b6mvNKafH0E9NBgj6l5L5cRjcTEjFPYsyWKcNq0CboJkmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyr1m0HZPMtCiuI7INzp/UtvJQ0mFuUP4Jqykmz0ydiJ+MOjJy
	E+WGLgzncZKh6M3L4J0JTNExcIZuhNcQBsoCDvc4gIGwtz4xiGh8u2IUGpE0JC/OPCpvARVMSQN
	Caw==
X-Received: from plbkm11.prod.google.com ([2002:a17:903:27cb:b0:2f5:62cd:f50])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:37c6:b0:2ef:f46a:e223
 with SMTP id d9443c01a7336-2f590d85b39mr1874355ad.34.1797646488178; Fri, 18
 Dec 2026 18:14:48 -0800 (PST)
Date: Sat, 19 Dec 2026 02:14:34 +0000
In-Reply-To: <cover.1797645133.git.akorn@google.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797645133.git.akorn@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <68ff530429cf224f91f4c36530b7aa944f0f9c13.1797645133.git.akorn@google.com>
Subject: [PATCH v2 4/4] hwmon: (pmbus/core) Select page 0 before reading
 registers on probe
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

pmbus_do_probe() initializes data->currpage to -1 and calls
pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD
(or PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION directly
before pmbus_set_page() is ever invoked.

On hardware tested with both Delta Q50SN12072R (generic pmbus driver,
which enters pmbus_init_common() with info->pages == 0) and Infineon
XDPE1A2G5B, leaving the device on the PMBus broadcast page
(PMBUS_PAGE = 0xff) causes PMBUS_CAPABILITY to return 0xff (no PEC) or
-EBADMSG (with PEC), PMBUS_STATUS_WORD to return 0xffff,
PMBUS_STATUS_BYTE to return 0xff, PMBUS_WRITE_PROTECT to return 0xff,
and PEC reads of PMBUS_PAGE itself to fail with -EBADMSG. On an
unpatched kernel, binding the generic pmbus driver to Delta Q50SN12072R
with PMBUS_PAGE = 0xff fails with "PMBus status register not found"
(-ENODEV). In addition, PMBUS_WRITE_PROTECT on Delta Q50SN12072R is
paged (0x80 / PB_WP_ALL on page 0 vs. 0x00 on page 1), so probing while
left on page 1 misreads WRITE_PROTECT and exposes limit attributes as
writable instead of read-only.

Writing PMBUS_PAGE = 0 without PEC succeeds on both chips and
immediately restores valid PMBUS_CAPABILITY (0xb0 on Q50SN12072R, 0xd0
on XDPE1A2G5B), STATUS_WORD, WRITE_PROTECT, and working PEC.

Add pmbus_init_page() and call it in pmbus_init_common() right after
clearing I2C_CLIENT_PEC and before reading PMBUS_CAPABILITY when page 0
is not marked PMBUS_PAGE_VIRTUAL and (!info->pages || info->pages > 1
|| (data->flags & PMBUS_FORCE_PAGE_CHANGE)):

- Explicit single-page drivers (info->pages == 1 without
  PMBUS_FORCE_PAGE_CHANGE) are not touched.
- Drivers with info->pages == 0 (generic pmbus auto-detection) are
  covered, and any CML invalid-command fault on a non-paging chip is
  cleared by the existing pmbus_clear_cml_fault(client, -1, true) call
  later in pmbus_init_common().
- Running before PMBUS_CAPABILITY while I2C_CLIENT_PEC is cleared
  ensures PMBUS_CAPABILITY is read from page 0 and enables PEC cleanly
  on the first pass without any PEC retry logic.
- PMBUS_PAGE is read first; if it already reads 0, data->currpage is
  cached as 0 without issuing a write. If it reads < 0, no write is
  issued. Only when it reads > 0 is 0 written and verified on readback
  before setting data->currpage = 0. Write errors (for example if
  PB_WP_ALL blocks writes before pmbus_init_wp() runs) are ignored so
  probe can continue normally.

Tested (backported to 6.12 on arm64) on Delta Q50SN12072R (pmbus) with
unbind -> PAGE=0xff -> bind (now succeeds with pec=1 and 0444 limit
attributes) and unbind -> PAGE=0x01 -> bind (correctly latches Page 0
PB_WP_ALL and 0444 limit attributes), on Renesas RAA228234 (isl68137)
with PAGE=0x80 and PAGE=0xff, and on cold boot alongside single-page
TI TPS546B25W (pmbus) and Infineon XDPE1A2G5B.

This patch and commit message were drafted with assistance from Gemini.

Signed-off-by: Arthur Korn <akorn@google.com>
---
Changes since v1:
- Split PMBUS_CAPABILITY != 0xff into Patch 3.
- Moved page-0 check/selection before PMBUS_CAPABILITY (while
  I2C_CLIENT_PEC is cleared) and dropped the v1 PEC retry logic, backed
  by real-hardware measurements on Delta Q50SN12072R and Infineon
  XDPE1A2G5B showing PMBUS_PAGE = 0xff breaks PMBUS_CAPABILITY and PEC
  reads until PMBUS_PAGE = 0 is written without PEC.
- Read PMBUS_PAGE first and write 0 only when the returned value is > 0.
- Narrowed scope to !(info->func[0] & PMBUS_PAGE_VIRTUAL) &&
  (!info->pages || info->pages > 1 ||
   (data->flags & PMBUS_FORCE_PAGE_CHANGE)) so explicit single-page
  drivers are untouched while generic pmbus auto-detection
  (info->pages == 0, as used by Delta Q50SN12072R) is covered.
- Added real-hardware verification results (6.12 backport on arm64).

 drivers/hwmon/pmbus/pmbus_core.c | 43 ++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index 03cbabe..a423a67 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -3033,6 +3033,33 @@ static void pmbus_init_wp(struct i2c_client *client, struct pmbus_data *data)
 	}
 }
 
+static void pmbus_init_page(struct i2c_client *client, struct pmbus_data *data)
+{
+	int ret;
+
+	pmbus_wait(client);
+	ret = i2c_smbus_read_byte_data(client, PMBUS_PAGE);
+	pmbus_update_ts(client, 0);
+	if (ret == 0) {
+		data->currpage = 0;
+		return;
+	}
+	if (ret < 0)
+		return;
+
+	pmbus_wait(client);
+	ret = i2c_smbus_write_byte_data(client, PMBUS_PAGE, 0);
+	pmbus_update_ts(client, PMBUS_OP_WRITE | PMBUS_OP_PAGE_CHANGE);
+	if (ret < 0)
+		return;
+
+	pmbus_wait(client);
+	ret = i2c_smbus_read_byte_data(client, PMBUS_PAGE);
+	pmbus_update_ts(client, 0);
+	if (ret == 0)
+		data->currpage = 0;
+}
+
 static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
 			     struct pmbus_driver_info *info)
 {
@@ -3040,11 +3067,23 @@ static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
 	int page, ret, vout_mv;
 
 	/*
-	 * Figure out if PEC is enabled before accessing any other register.
-	 * Make sure PEC is disabled, will be enabled later if needed.
+	 * Make sure PEC is disabled until page 0 is selected and
+	 * PMBUS_CAPABILITY is read.
 	 */
 	client->flags &= ~I2C_CLIENT_PEC;
 
+	/*
+	 * Ensure page 0 is selected before reading capability, status,
+	 * write protect, or revision registers. Devices left on a non-zero
+	 * or broadcast page (such as PMBUS_PAGE = 0xff) may return 0xff/0xffff
+	 * for these registers and fail PEC reads, while still accepting a
+	 * non-PEC PMBUS_PAGE write.
+	 */
+	if (!(info->func[0] & PMBUS_PAGE_VIRTUAL) &&
+	    (!info->pages || info->pages > 1 ||
+	     (data->flags & PMBUS_FORCE_PAGE_CHANGE)))
+		pmbus_init_page(client, data);
+
 	/* Enable PEC if the controller and bus supports it */
 	if (!(data->flags & PMBUS_NO_CAPABILITY)) {
 		pmbus_wait(client);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


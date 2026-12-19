Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646488;
	b=brDTfYPBIUATR1Ff+JhL8YhDJFJNJo9X4WrpHYUK5t34nC8z6R7ZI/3sUxyNlWLbJonO
	 xUv5cQP2Q8lz8wmHnr/s6zY/DIYT3LLzgxywgK97PFKxmftiR9/GoLlf/0bZuwz53joBk
	 MPGXPZ+cskjajVTBIxuub0bOGW87VOAa6pUoBWzX4EP5olS3DWGtvOhuuN1hJZOUvc24f
	 bWuqzbslCJhjRNw29ah+QkoNjrLJKxVWOVJtvx89ZOQ8FgTRvXIvv2L5QuYYC/QswWN/0
	 fItmAbidHgkVtydNeRe1gQC0D7AFz5H4Uvs1VGgoC71nMZA10XkdvragwzaS3uFUhsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wc96n0FMv1fWh1+GL7WJcq25Qt7dyZLBIhdzkfU7m2A=;
	b=SrAz7i8CfPeNFL13a/b3ppgLsIGS0FeX/vD0Trp56A4aC0tR40tPtThmsDc1A0/W7wDj
	 ixw1frc+LZ3FnC008xIo//C1xGW5F/AmW+HbF/doQX+pPxBzbsZ1CLDhaTkArQ1uOZNj2
	 oYOX8T8alw0VoUicbQFa6Hp47XTqtoKwqAM7xPrMc4BGvAPIhX/nvJf3ZlPfTb3fYQf2w
	 nTIlTaP9aAaC2mG6ZkkcV8Wjj0Hv2kkxO3E44NSBCEVTbRl18BckTaW44zmiXoJl2IKUM
	 blo5fd/yinGCoQJ5/mE/wSKo340K4d/ZoSRE2fh+CmSy/mC70vzjR7ApPt9ljd1Ql2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S6IHSdxn;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08CB606A338
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 02:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08CB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S6IHSdxn
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08491d837so17262405ad.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 18:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797646487; x=1798251287; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wc96n0FMv1fWh1+GL7WJcq25Qt7dyZLBIhdzkfU7m2A=;
        b=S6IHSdxnBEwAOeAsdo864lg6lF+GKpoCBLh3qJwyjSqqXQdUgZtMHTMbP6K7LDdjVW
         M1Q0x9b5L67q0Gk6VD9Ddsnm9CrHu/bhoL1WrDu0UedSyiKyEkf8E7OQPdDJG9h1gjqq
         nTUGykCJc2J+tzdba8+Eqg8kl+jnnZoaq2R+f/VuNCNGtzwObz0vir1Ht3sEbtKb70T/
         dkj5Oa0YuBCBrL3UqmtyM2UapJitFowxkT7JYRnziClaJagBLYXFGtJ88mqhOrqtdPSt
         AoKZs68Lk3dfCpGb91DCzTQS/RvVopv4FZem/VkmK47dYn4l+mC1cXQYGvzeIBrkP8aS
         V01w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646487; x=1798251287;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wc96n0FMv1fWh1+GL7WJcq25Qt7dyZLBIhdzkfU7m2A=;
        b=1hpl67DHxUFlxjHCvuGECebxErWaG4Ckbj9J+dgxhRzLFceAywv/RB/wwSSlZJ0+BI
         22w1DKURc340Gh0jDkKdnL40xm37QST1JxdrVinpVwk4bDkmF9F0WneQxyCKy9crhmZR
         DKouCtu9rDNzhIGtju91KdTXGIloiKbMj7SK9UyJGhvWiCdBbuj4JMe1lSD1v/rPjhSB
         p+riebg9hDhl6Z/96Yuy9H3Kog+GsICN3G/353iFN07bge4w+LsKiq9qjHfBP2zAJGk0
         TY0Yj/uCxjtO8eVKb1yonlvo7t1CcXoDO1VN7I9QKwcwOIv56l5udkf6Nscb7HQEjamG
         BUxQ==
X-Forwarded-Encrypted: i=1; AL+hErFnfn7p0Px8ZzJxKYKMBNy1tBK5iD1tW9XkoEoxosmwLWPvuqHb0dEqX0OWdtB4b3XcgWA/M6HQZ3gsyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkUqZHzNnpr9c0B/eHPWG+ek4VitBLvBinAgDS0FB+pN+/TtCn
	yE1VKtVwiMoy2VxWPL92RSg8PHXj3X/WNfY4qxENkvYSnt9pmmmPCPdYw55GWZzKMI8gSpYb8i2
	P5Q==
X-Received: from plkn8.prod.google.com ([2002:a17:902:6a88:b0:2f5:6773:cdb3])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2284:b0:2f0:436d:bdd4
 with SMTP id d9443c01a7336-2f58ccc54dbmr2758305ad.32.1797646486990; Fri, 18
 Dec 2026 18:14:46 -0800 (PST)
Date: Sat, 19 Dec 2026 02:14:33 +0000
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
Message-ID: <616ecef9588610bdc7f7bf3caafafa0f0e79e668.1797645133.git.akorn@google.com>
Subject: [PATCH v2 3/4] hwmon: (pmbus/core) Ignore 0xff when reading PMBUS_CAPABILITY
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

In pmbus_init_common(), PMBUS_CAPABILITY is read to decide whether to
enable I2C_CLIENT_PEC. A return value of 0xff is invalid per PMBus
Part II Table 7 (all reserved bits set, as seen on unsupported reads or
on devices left on broadcast page 0xff such as Delta Q50SN12072R and
Infineon XDPE1A2G5B), yet currently sets I2C_CLIENT_PEC because bit 7
(PB_CAPABILITY_ERROR_CHECK) is set.

Ignore 0xff when checking PMBUS_CAPABILITY, matching the existing
ret != 0xff checks for PMBUS_REVISION and PMBUS_STATUS_CML in
pmbus_init_common().

This patch and commit message were drafted with assistance from Gemini.

Fixes: d830e27dac26 ("hwmon: (pmbus) Enable PEC if the controller supports it")
Signed-off-by: Arthur Korn <akorn@google.com>
---
Changes since v1:
- Split out from the page-0 initialization patch per Guenter's review and
  added Fixes: tag.

 drivers/hwmon/pmbus/pmbus_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index b7f2f01..03cbabe 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -3051,7 +3051,7 @@ static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
 		ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
 		pmbus_update_ts(client, 0);
 
-		if (ret >= 0 && (ret & PB_CAPABILITY_ERROR_CHECK)) {
+		if (ret >= 0 && ret != 0xff && (ret & PB_CAPABILITY_ERROR_CHECK)) {
 			if (i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
 				client->flags |= I2C_CLIENT_PEC;
 		}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


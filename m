Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024298;
	b=JLAMUmkVSg6woVjE5zFo5DFxOODASPEQco7uzENd1x3azT5bP+sQ5p3o2lq+taf8Ln7E
	 zkdMNLTqHOkBQ0sd/AJm3j0mgAeXhgxy6Am+v8hwkrlkcxutb4ST+RXlGRi21iLePrtDr
	 fs3xuscoYNXwk/qsK6I+Tq3JgKOq7xy4FMBeN/ZuzYztKRb5dhZZ8loSW5h678C+JykSa
	 cWYAOTkGiZ1JnGZ47Yx2yzpvxONwtufQgH6UuSzyQfunuEWPLqi49EXyxSu/qAyKsjIlw
	 7hWx4KXmyJYDa5rKQTvSS3NwWX/V37kYUTg52bfiTPE81IP92Hd5G98Et+9Qoy0QhhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VAuGOkJee0s1wRvFyer6ZDS7AdZOu2Ar1awm75I9hms=;
	b=y6bnrwSJNDXKlDCdqx/DVO19kMpKdEwkRyyvkNuzxznfyXkOrkJAm7vkcsdnmpaC8Br6
	 wtf1+4owMWzTaRUUuuz+UvwlsOqIMFxdV1DI1d7bJmZMUPVRhi3+TK9h+iHh81J0UzYFw
	 FOIr1ca7zh4UMw1N5pQgCAIZ5ETPJvxAeI7FsSJZzcxEdQbrlpYNCUP2/tyfbjuEbY4Ai
	 Sm6SaSPRbFvZxY3n88mfiU79mOEnMlxseyiA7TTQVpQSG0XIyNkAWaxoEpUt18HFRnbLM
	 Z0E0dq510+7UDBr7u0HSuyc65a3V6Wr/mdMIppkQ8GPvQJw45KyLBOc74ZUsI5CaMGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYTrdshf;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BC7606A333
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 11:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BC7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYTrdshf
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so17194415e9.2
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 03:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024296; x=1798629096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VAuGOkJee0s1wRvFyer6ZDS7AdZOu2Ar1awm75I9hms=;
        b=ZYTrdshfgRvro5aM3LapaO2zUTvIh/rf/bepnsQtoECcoUga56r22FIBJLQR1qsAB3
         XJcGtm30vz0B0Rpodu/qkh2Yt0vA2fxASxdwMhSE18uuypf+SGazbWA9j1zYXRUkOWXe
         aHpj9Q/RRiF73cDvldEI/K1sVkbsfZGgGnXZDH/4zw3yRp7xRC4EBk6ZzLtQSlyTXPZ+
         JnDIkTGAaSCy5hzMK0B5IhPxqzxDTS0OW9FZhtNW2aiSL4RmsFN8tvKf8JyMvbhoykGo
         nQpQ6SlsJryDj/fpH75/N/9C8RuhjE1NG02uugBq6few/ziIoRgHUgkFpYiNRp89AjE5
         bmXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024296; x=1798629096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VAuGOkJee0s1wRvFyer6ZDS7AdZOu2Ar1awm75I9hms=;
        b=Y9qID07ycnZZ9R6FZlPlJfAnwg5SPxHdwgqTCCUAM5AE2q52MbCzUWVPxbYHkZbun0
         0gof2XAY54FnIUye38hQHub8t20kyonX/O4/2GunyTbVpjuFxgSa/AYFnJoIeMvHx5l8
         L9k+BGkjng6oMHmx2LgNKmH46DqwIoD2V3A1qD3P5KteuxzjiBxoYIaSeKhMcG6tngn/
         WIvTzAfNu17WBFIKkJTzOxmWnlBBvZHWtYdfI8RMMRpGY0km5eXYXxx12yv6DIhuAGtF
         SS77iR1JaErgp5QPHjhu0QLylyhjQTsP69bhytJSd4limFulFpkvUgEOtw+9MqhVaDlb
         kMKQ==
X-Forwarded-Encrypted: i=1; AL+hErEOCOUsqnwvf0TOxxzVONQ90WfIUQYxTFByS0lGuMH6FsKuwRUjiC3z1oTPd7/9HALgLaUNAlwz4QHccA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHd2TiFffrM4CdmvXlnghOiwE8BuW1Qsa5KrupcA69nDrERB9gq
	XsMhvoCZAH+u2750gDeee6g4E0xiZuHYQJSEaswcN9N5toTiYxEoxzXN
X-Gm-Gg: AZFdTZfc4bkHEcpF07Wb/Hxhvrn+cA1NUdrQ6gSK1lgkMZjJLqsIPgSUySaLzUIv2Pd
	TpYA+OwfQ/shmpdR8YRDxyVXQEstgw0vhn3lj9fJCrYPA3NGXf2yCd4Anx4iVtc0rhMGv2yazRA
	edqQ+jxsE3CLmOMJHp2KRXvIP+p0gMQd1R4LT3wwpzkgfdUspVOuGF6wN5hPpJGeeBr04cCAhOB
	9YZrQ27J+GM2jHXoA/BdlxAEap6NfppLGSsz0rYUQ+rIXjwOlsffHteUAUqbFXiE6vyECgLG+nU
	P+Orw63BeAx2B02CmGHLUXLXjYOx6AknhENu/x1Tz3J5pfuiNOXYaifDqlwCw5asAC2YOqPxbLT
	dCPeAuZ6H8n79TJ7jPWsm3USuvjztnXcrGUKG+0jH64Xa0Jdpjb1KFKFrafEr54Nli7gUz1ql7u
	r6tk9oxucaUx79V2nLK3g/lNC76DMoQEVvNndTndErprasuJhfkPaUCpbhVP3iG+cAoncACQkP+
	6j9fWI8XwYFnT1pf0k35fjTYxNvTozwEpgxb/YUxPSUBJ1rb4c/CJpa4rEBW5Bq2eOD1PXDosyi
	E/CK719IuTaWmFmlWMKj4b5kPvz+LzzGyIs5/tbWDqQ373luCLA6lEZqR4oCSTvXniOq+8GL5GY
	Dlkn37gTvKmaZ9cMcyPrD8tB2MqWASOa0EoHb3MYt
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr80194885e9.12.1798024295725;
        Wed, 23 Dec 2026 03:11:35 -0800 (PST)
Received: from al.lan ([2a00:23c8:73de:301:ff5a:531a:9575:1c0d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm287029185e9.8.2026.12.23.03.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:11:35 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Denis Pauk <pauk.denis@gmail.com>,
	Ed Brindley <kernel@maidavale.org>,
	linux-hwmon@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH] hwmon: (asus_wmi_sensors) Fix memory leak when refreshing sensors
Date: Wed, 23 Dec 2026 11:11:29 +0000
Message-ID: <20261223111129.126145-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

asus_wmi_update_buffer() passes an ACPI_ALLOCATE_BUFFER output buffer to
the firmware's update method but never frees the object returned in it.
The method returns an integer on the supported boards checked, so each
refresh leaks 32 bytes. Reading a sensor triggers a refresh at most once
a second for each sensor source, and any user can read the sensors.

The driver does not use the returned object. Pass NULL instead of an
output buffer so that ACPICA discards it.

Fixes: 548820e21ce1 ("hwmon: (asus_wmi_sensors) Support X370 Asus WMI.")
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Notes:
    Tested in QEMU with a mock WMI device that implements the sensor
    interface. Before the change, kmemleak reports 14 leaked objects after
    14 refreshes. After the change it reports none and the readings still
    update.
    
    Not tested on an ASUS board. The published DSDTs of the 10 supported
    models checked all return a value from the update method:
    https://github.com/asus-wmi-boards-sensors/asus-board-dsdt

 drivers/hwmon/asus_wmi_sensors.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/hwmon/asus_wmi_sensors.c b/drivers/hwmon/asus_wmi_sensors.c
index 9e45cca22c6b..961d63a17dcc 100644
--- a/drivers/hwmon/asus_wmi_sensors.c
+++ b/drivers/hwmon/asus_wmi_sensors.c
@@ -343,10 +343,9 @@ static int asus_wmi_sensor_info(int index, struct asus_wmi_sensor_info *s)
 
 static int asus_wmi_update_buffer(int source)
 {
-	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
 	u32 args[] = {source, 0};
 
-	return asus_wmi_call_method(ASUSWMI_METHODID_UPDATE_BUFFER, args, &output);
+	return asus_wmi_call_method(ASUSWMI_METHODID_UPDATE_BUFFER, args, NULL);
 }
 
 static int asus_wmi_get_sensor_value(u8 index, long *value)

base-commit: 50c9c7edca13087158c7df415d27d0582d989c89
-- 
2.53.0


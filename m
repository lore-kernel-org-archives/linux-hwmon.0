Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563708;
	b=EHuTJdB76gj1ELZVQ1SYUgZq+tJJ4c7Fy2fdToubM9WoLb179WiC3F4p4Kk9OrOPYHaf
	 GVvFhECJF1VeOBd3snUj8vqbPm0tmICMlBT0CCWmRKVDAVdLl6KcYO7NLPbXrY2a2K6pa
	 XcOzmCBV9px8zLTjjSqlcGCnMWFuCWkjuaEtcLtdSneaNyj203Zel/JHPpf+PBuWPWmhc
	 mVq/bUxP64XUUeotZy+wQ0oXuF7WIHl57GWwrXSDa17S9mdWVMG5Cvp5EKzWwkzW5A5/w
	 ZSYTmQP5UvxzwR+Wrux/+0a5V7I9HzJ13u6ONQZJF+njc48BDcTZQZ9bhzp3ymfwi4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LaMYqoYxC8V7MThznmze/hEurbOqG9UKM5CzjIYVfSk=;
	b=JJDL2fFgoqDHu8V0yA6Hu5pzGhTA4U9AtdbBjzxobkFIEYZoN9pFv5StOe/A38Iwda8P
	 X9O5cwfG7Ad6UksfRtprCYmNXhYu9knJYfuAQOiIpCpaSTxAhVysefHz9GIWVVwNg7m5d
	 QKfgxs0rrOWFKkf3kLaekFuBxN22KHaaMO4wEY3r1jZIx0NeWR6MZhocrS+PJry8ja8+/
	 ffEh2VFICP6XyXO8SPcO6USc02fSh2W1syI9yg0R8H1H5dUcq4gz2c/BZNl6QzfcF+SlF
	 zUOe5Z7zUFuMY+KDNvAyguLxYLwfqJRzrYG0/DaKK0iDcJs3Tkg9FaOroKto2QnknCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHgvh0zl;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B9F606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 03:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHgvh0zl
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-68093fbb824so1235571d50.3
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 19:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563707; x=1798168507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaMYqoYxC8V7MThznmze/hEurbOqG9UKM5CzjIYVfSk=;
        b=GHgvh0zlu+LHxYETjoAnc+cFe2UjZgK1euO1H5RTBnQzfi+xHCGakz+9wnxO4a1HUq
         rdZbwlc1RK9XLwWCM0Vqbzcw1Z8TbIef4x5F+PDfci1xspdQPmiv1eCJ8KLBwJAfNj97
         ayiuzVjIgEHMqP4n7h+toGTH2xHrGGVF7IylGHKFwL9ZyosoDMJ2XaPP19Qk1ywAYSqI
         +4lfRWlcyMBDC/UgBwNsMv7KFoLsZ26KozxZfKV0xkz3xq8r0FtbMTt++A6/Lf4l68go
         sJismEJ7OHvWrctGvAT898+Rzrjd45/Icv7z0ISxVChlGnI/0Gisg+Osambz4vfvyUQm
         1x+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563707; x=1798168507;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaMYqoYxC8V7MThznmze/hEurbOqG9UKM5CzjIYVfSk=;
        b=IcO1kpLf5JQBBUmswpgJVDYefiA1lXEFko3ejiW9Ew5GwB9ewtnlK44OEO5EvpNvrf
         m0Xg5nwWg47s5tPlKU0OUz7Mqa9SEMoi9WtNFrACUyouoXLngJoCM6LYODeiURPbl+aP
         7+m+4a/JrU1GjDDhH0fKbS4wAmx/7jjzBtWoK4AZb/q2XWVdT+G9EIqOzGmlVzAoctLq
         N08UO41VfE9ljWEQb4Lar9UTJ9Aq8tMpC7g+/xb8Mv8b8xqmLqwdzdClbzpDGozg+tT6
         BTueihStDhY2GF2B+zPO0y4DTatOP4GlqY4gnchqdTk+UKfmOKBpEEX6g5mhhsaL5OFw
         Cdfg==
X-Gm-Message-State: AB4q+uFufM6uQn9V1cc8KlrsmejDCVCMEg9Zv73ddW35xvk5uijd0FNv
	L62M5p4y94LZb2hQX3PgA8xkq2yCJ/cNRajRmFLlSNqvy9QKKZi6cI79MhdFDEfPOlw=
X-Gm-Gg: AZFdTZeUUi3/xFKbHEwiVh74bY/7u4sBcf5/otQsrFNfEmdtwtIagRipG97fegam+GR
	Q84eRD3mb4kLxJiAOsNWY2cU1mPATyWlokGw76yu+tdHa/VAExuOqQFtvmYNV8xdjnma1BcrD4t
	RW+rZSvpGHtnsVHcVaHRxvklzZY/zRj5wnkt7cmSANhTQhSbxHSEXGXeNaOqwS/F97sidETZtPx
	11pvio4aZ+JALmB5dh2p/Bngggd2CeCx1n/knEmZseAkPojAYhasLkcRsBTnr4cj9RhFdZOHvTg
	qKiFbKZdPpIYqJuo7YlkJAWDmPLsUJNb0CxM/gTgPUXkkikjzlIfy0f5hEGGe4LbuinrAZWQ8pV
	0/TxDTeFZiptrrQQ1MVJu4M6xgLGDzyCZDSy9fQMZzJaO/KK2fO0r1tBjCBgSlwgVXWYq0++cea
	2daYsI2u8aWVd1TiwAqjaWWJ0I1+PfPoeAP1bouDv0rFFa4rtnB62GZ9vqyviYN3yWZnzxe7fDD
	GFz2bfxqbBcxo36s33z18zTHTpSqHb+nGw/vw9H0bwjXy14ZS3TVPMOakBSIgt4KoO/Tm45tf9H
	dbp8VZT7GDVpVPi2t9qBxf8wvRnj2uF8Ll7KZcCYrV/GjIk2AzmcBKbuf0A6XQ2XbMHP9K9lTN1
	Ku5iN5FI0/aZrEnPMcDxOuTf4rx5unAaVsf091Z7m
X-Received: by 2002:a05:690e:b88:b0:67d:c588:e55c with SMTP id 956f58d0204a3-680bd374652mr1565940d50.5.1797563706962;
        Thu, 17 Dec 2026 19:15:06 -0800 (PST)
Received: from wimpy.home.lan ([24.99.5.57])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361c96sm3933848d50.7.2026.12.17.19.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:15:06 -0800 (PST)
From: Richard Ahlquist <rahlquist@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net,
	savicaleksa83@gmail.com,
	me@jackdoan.com,
	Sergiusz Michalik <indivisus@gmail.com>,
	Richard Ahlquist <rahlquist@gmail.com>
Subject: [PATCH v2] hwmon: (aquacomputer_d5next) Add support for D5 Next flow sensor
Date: Thu, 17 Dec 2026 22:13:12 -0500
Message-ID: <20261218031312.133485-1-rahlquist@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Sergiusz Michalik <indivisus@gmail.com>

A flow sensor can be connected to the fan header of the D5 Next pump
instead of a fan. The pump then reports the flow speed at offset 0x59
of its sensor report, in dL/h.

Expose it as fan3_input, labelled "Flow speed [dL/h]", in the same way
as the flow sensors of the other Aquacomputer devices supported by this
driver.

Tested on a D5 Next with a flow sensor connected to its fan header:
fan3_input reads 295 to 301 (29.5 to 30.1 l/h), matching the flow shown
on the pump's display.

Link: https://github.com/aleksamagicka/aquacomputer_d5next-hwmon/commit/264d57c8811b
Signed-off-by: Sergiusz Michalik <indivisus@gmail.com>
Signed-off-by: Richard Ahlquist <rahlquist@gmail.com>
---
Changes in v2:
- Use the original author's real name in From: and Signed-off-by:
- Describe the offset and how the change was tested
- Send with git send-email; v1 was line wrapped by the mail client

The unversioned resend on Dec 17 was sent without a changelog by
mistake, sorry for the noise.

The changelog was drafted with an AI assistant (Hermes Agent) and
reviewed by me. The code change is Sergiusz's original patch, rebased
on hwmon-next.

v1: https://lore.kernel.org/linux-hwmon/CAEEz9T1UZWa_VW4zRkokV2V5qU752wjY9Dmaui=yZ1Hs-iDQYg@mail.gmail.com/

 Documentation/hwmon/aquacomputer_d5next.rst | 11 ++++++-----
 drivers/hwmon/aquacomputer_d5next.c         |  8 +++++++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/hwmon/aquacomputer_d5next.rst b/Documentation/hwmon/aquacomputer_d5next.rst
index ad8f85b..253d2a0 100644
--- a/Documentation/hwmon/aquacomputer_d5next.rst
+++ b/Documentation/hwmon/aquacomputer_d5next.rst
@@ -34,11 +34,12 @@ speed (in RPM), power, voltage and current. Temperature offsets and fan speeds
 can be controlled.
 
 For the D5 Next pump, available sensors are pump and fan speed, power, voltage
-and current, as well as coolant temperature and eight virtual temp sensors. Also
-available through debugfs are the serial number, firmware version and power-on
-count. Attaching a fan to it is optional and allows it to be controlled using
-temperature curves directly from the pump. If it's not connected, the fan-related
-sensors will report zeroes.
+and current, as well as coolant temperature and eight virtual temp sensors. A
+flow sensor can be connected to the fan header, in which case its flow speed
+reading is also available. Also available through debugfs are the serial number,
+firmware version and power-on count. Attaching a fan to it is optional and allows
+it to be controlled using temperature curves directly from the pump. If it's not
+connected, the fan-related sensors will report zeroes.
 
 The pump can be configured either through software or via its physical
 interface. Configuring the pump through this driver is not implemented, as it
diff --git a/drivers/hwmon/aquacomputer_d5next.c b/drivers/hwmon/aquacomputer_d5next.c
index a0f6a7e..e2e11d6 100644
--- a/drivers/hwmon/aquacomputer_d5next.c
+++ b/drivers/hwmon/aquacomputer_d5next.c
@@ -158,11 +158,13 @@ static u16 aquaero_ctrl_fan_offsets[] = { 0x20c, 0x220, 0x234, 0x248 };
 #define D5NEXT_NUM_FANS			2
 #define D5NEXT_NUM_SENSORS		1
 #define D5NEXT_NUM_VIRTUAL_SENSORS	8
+#define D5NEXT_NUM_FLOW_SENSORS		1
 #define D5NEXT_CTRL_REPORT_SIZE		0x329
 
 /* Sensor report offsets for the D5 Next pump */
 #define D5NEXT_POWER_CYCLES		0x18
 #define D5NEXT_COOLANT_TEMP		0x57
+#define D5NEXT_FLOW_SENSOR_OFFSET	0x59
 #define D5NEXT_PUMP_OFFSET		0x6c
 #define D5NEXT_FAN_OFFSET		0x5f
 #define D5NEXT_5V_VOLTAGE		0x39
@@ -331,7 +333,8 @@ static const char *const label_d5next_temp[] = {
 
 static const char *const label_d5next_speeds[] = {
 	"Pump speed",
-	"Fan speed"
+	"Fan speed",
+	"Flow speed [dL/h]"
 };
 
 static const char *const label_d5next_power[] = {
@@ -876,6 +879,7 @@ static umode_t aqc_is_visible(const void *data, enum hwmon_sensor_types type, u3
 			case aquaero:
 			case octo:
 			case quadro:
+			case d5next:
 			case highflow:
 				/* Special case to support flow sensors */
 				if (channel < priv->num_fans + priv->num_flow_sensors)
@@ -1709,6 +1713,8 @@ static int aqc_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		priv->temp_sensor_start_offset = D5NEXT_COOLANT_TEMP;
 		priv->num_virtual_temp_sensors = D5NEXT_NUM_VIRTUAL_SENSORS;
 		priv->virtual_temp_sensor_start_offset = D5NEXT_VIRTUAL_SENSORS_START;
+		priv->num_flow_sensors = D5NEXT_NUM_FLOW_SENSORS;
+		priv->flow_sensors_start_offset = D5NEXT_FLOW_SENSOR_OFFSET;
 		priv->temp_ctrl_offset = D5NEXT_TEMP_CTRL_OFFSET;
 
 		priv->buffer_size = D5NEXT_CTRL_REPORT_SIZE;
-- 
2.56.1


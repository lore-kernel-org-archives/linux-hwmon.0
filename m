Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797403198;
	b=cxKzXtzWHkLD4jpB70s49EaDc1czxTsrIHLSxPknzGjEc1ku03LKHNG1z8bTBxRz4rO6
	 A3zW1LKShJ+92Bfj5ZfH0RoJfGtRos7Q6p8oBOMJh5ArtSvM2QHooD2ILnYwJCKrtorui
	 xSQwXlvEN374nNliPji/oFZ4/6LYqXxK5C3ZFofrA+yFk1vYxKRuDAwhrEeJCxpbJaY3I
	 fWhRW05NMlYdQlzRSlzAE1r1Kx1/W52gMrRm47D43g2CzE/d9oDLFtA34TPe6uq/xL74X
	 MN220lAHxqYBeH0VX8VppzpaSA9LtxE2evLWSwrGtMGQGixGchIpZidw/FGqHavGTDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=opI18jCezKCe58ZBbSOJFJoPfIBSJcskwDG4cWco/KY=;
	b=s89iWDGnb+6nGhti+drjwytBfFPCLsVpNBRGyYL2I3kXjGB0k1mqBqnzA7HefEQNGJLn
	 pxkYm7aD76Jcbfc4pyywPKJr04hifT1gYnxHvolbc16d3R4DadSDiFLIU1hFP97T9luhX
	 GpHFnoriZpsgwcWq9YX4rHI3A2gLJ8fx3LlF4xgZ8Pc2MkNev89ifYuH35OIyCqMdAuaa
	 iJRfdJ3yQB3PrP/2fI8UadXQD+C4OY4IEJp5YrwdOrK8NPdKPr000nZef6gW5CS+m5b2u
	 V8p/VRdiLttgX1z+JuyERkcVhhsc02wrxpx1Z9shyJoEsbnNd9ZL9qujEcKVCzqAcOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyX8jx8z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE17E606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE17E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyX8jx8z
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d28f75d62so235453466b.0
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 22:39:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797403196; cv=none;
        d=google.com; s=arc-20260327;
        b=Q3JfEpdt7J/vNGAc86ITm2BUqw5KR8wzoUT41kEq/3xSbEIGqIYqI9M+hBDnBAPe/Z
         gs1vJsrHkXYR3TxzsBLImCVQKxeLbCBRbPfHdkyOpmcxbMt/oiUqVU5F3Nx/DCye0T/3
         yqERcQ7IrX+yNZA7hUasTxcCwZ/FMZr0SFAOt7YCtybH716XlfPvRE/QrKI92tmBnM2+
         RbgdBXEewnN6VlyO7VL7kOaGgtL1oxjdrZ8Aw2/3Br+wNHChfdVdvl8muLsAprIkayzy
         f8olMqc8fFdzSht9qitB4FJU+xdW+Xt7WOYqDmjZaHr88VSXE1y3XdJd5zly9x3TfbO+
         UhwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=opI18jCezKCe58ZBbSOJFJoPfIBSJcskwDG4cWco/KY=;
        fh=ZkPqaCV90B9P1Y5ayX0z+PlGQWL81w3WVdPLjiBdtnM=;
        b=oBfFKukkoZ71y6ZdQeFfLrftdgG98JcwZzU/QWgqYYDdZRgaDgP4cOgRghzqnKUwTs
         DMp7ejkvhEp6xgDm0dM44JVkHP/2QlZ2frjQBeazBfnBtJVFfJrTBMRWE65MfJChe+Ll
         sWDIMAr5HERLdjLX9rVdbk4/EHxbZUXraya0Ty5mgYeeBV7L47CkLGrVak0uc/aeG3Vv
         8WulElUka2bW6lZbk8L8KwYQWtJ5UqQSF70ZiBKEk9Ha94f/rVuO5MFBTGRjLD40OF6t
         pi46yrVsYvJbddhUvbc46dxozsm0l479ykFYmII0QAUXXBR2nwqymeLiU7gPk321qxta
         8Q1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403196; x=1798007996; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=opI18jCezKCe58ZBbSOJFJoPfIBSJcskwDG4cWco/KY=;
        b=yyX8jx8zr4RE67agikFA4HOsoHaMP2SepzQp1aGVKtJpVXuTjSW8P3q405BSCejrMn
         fZKpfKtt3lEj+9ZC+ybxwIm9JyfZZaZiFxMfkzxhmJH/qkPnDtiQJtyf9JX0KNL8WXq/
         jjKTG3ZOssq6IBC8gQnxBKXW5W+5HLf0b6AAhnRT0dqQo67QoxYfBsYNjOrqyKHcmt9M
         LQ3spRo7FOghAMlo5474PIAzgUcGkZXTD/oDnc9XgIq2smKwVB8PWoTvytnvVF4QpoGF
         UJS7X+txGD/tc0vWlaQ0g9TuuzOQlqp3bFrmzMdhmFR8BE6RidWkkb6aTiocpse5jYSv
         IjJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403196; x=1798007996;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=opI18jCezKCe58ZBbSOJFJoPfIBSJcskwDG4cWco/KY=;
        b=v+C3pqkpWKhcN2RLg4ZNjs5w7eC2y7mg0LNadVY59GYWbl3fMfnJG279/Rj4JmKQzA
         ZB3XOurJ7Xk98xC1vJsxDbmsIGK/EbOh7HlX9MxBltRbtpC3IcVZ2BCeYZmGqnYv0e8h
         2s2E5Ql99M4AsC7WECN6PoxHs/HqGUnVHLh8MjahxdILzMc7O+ePSzCuZhIkMLuN2T9+
         96fRJPhZirpEPaZJmCuDwvb4utW3Za34CJNWMj6RH/dps50sJi3kdXIHbfUUpQ3h6xYq
         YFXKjPcKhl8H/dRg6fF1VcAYRXz8PF7zMvawXzXIdRZlMJzEQnh4uuJRzAt0cNzSo3M4
         rVyg==
X-Gm-Message-State: AB4q+uFvB+RGLhBH9OiclCAcqSnaSRQgsa4K0k0kD7upP5Cl6H6z/S8r
	Nw+qVec2vZ8guNobcd43k5eLw+BYG5gafPeVb0ynXHrY7KlchVWKtSyvoWLxP5HxPdQxajfm+rv
	9FrZHE/LxHS1hy48+TO9F4ayg5CaXzKq5j8iq
X-Gm-Gg: AZFdTZfIy5X3Hr7WbNOVEeimvn97OPRwpsqW9JQse0WuJHJ/qBp6cej+8FljFqTcV++
	8zxEjX0oUlCrKu8qrRFJRH7wuZYjNe3nUd+yCbMGsytNPBAGknp3aPHQRnTyjcmmlm8Dy/lcDph
	er0PjuJYl1fhBSyww+cXWZE1vdku7Xd0olhysAJr9vI725Zkdkfzj3M9RkVdVIiM/EgX2BrMktz
	dUXLE093DsmDB4xonSCpKYSunctvXhRuTfdIt0E0ai+DD/+Q2U/0BYSopht1RWSMi5uptmwU0Np
	3adplx4tYysdfthp1f+IX9DBluS4L3kZOEh4cto/dyOX1DZ4o9dAAodED1SoKIHtxG5Bl68I/s7
	uxUnmRnn2v7CvgAq1EirtRd5WjF9Tifafqo+I9mC6ZLfIDxwbLuB3iDpDpD3Ggedf+7/MdAfkag
	+OhlB0DoH2oM6QFlPkIXHruOsij0wiFM3k6glmuzHYh9EmSNIH2w==
X-Received: by 2002:a17:907:cd07:b0:c55:73e8:3842 with SMTP id
 a640c23a62f3a-c56751e60fdmr66887166b.35.1797403196183; Tue, 15 Dec 2026
 22:39:56 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 22:39:55 -0800
From: Richard Ahlquist <rahlquist@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:39:55 -0800
X-Gm-Features: Aa3M54p1hkTEqIm1GWW0g-ek4wv9z65ID8Y8DUUuUAzSo0rXRARoyejsFX3ZRPg
Message-ID: <CAEEz9T1UZWa_VW4zRkokV2V5qU752wjY9Dmaui=yZ1Hs-iDQYg@mail.gmail.com>
Subject: [PATCH] hwmon: (aquacomputer_d5next) Add support for D5 Next flow sensor
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net, savicaleksa83@gmail.com, me@jackdoan.com
Content-Type: text/plain; charset="UTF-8"

The D5 Next pump can have a flow sensor connected to its fan header.
Expose its flow speed reading as a fan input, in dL/h, consistent with
the other Aquacomputer flow sensors supported by this driver.

Signed-off-by: sergiuszm <indivisus@gmail.com>
Signed-off-by: Richard Ahlquist <rahlquist@gmail.com>
---
 Documentation/hwmon/aquacomputer_d5next.rst | 11 ++++++-----
 drivers/hwmon/aquacomputer_d5next.c         |  8 +++++++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/hwmon/aquacomputer_d5next.rst
b/Documentation/hwmon/aquacomputer_d5next.rst
index ad8f85b..253d2a0 100644
--- a/Documentation/hwmon/aquacomputer_d5next.rst
+++ b/Documentation/hwmon/aquacomputer_d5next.rst
@@ -34,11 +34,12 @@ speed (in RPM), power, voltage and current.
Temperature offsets and fan speeds
 can be controlled.

 For the D5 Next pump, available sensors are pump and fan speed, power, voltage
-and current, as well as coolant temperature and eight virtual temp
sensors. Also
-available through debugfs are the serial number, firmware version and power-on
-count. Attaching a fan to it is optional and allows it to be controlled using
-temperature curves directly from the pump. If it's not connected, the
fan-related
-sensors will report zeroes.
+and current, as well as coolant temperature and eight virtual temp sensors. A
+flow sensor can be connected to the fan header, in which case its flow speed
+reading is also available. Also available through debugfs are the
serial number,
+firmware version and power-on count. Attaching a fan to it is
optional and allows
+it to be controlled using temperature curves directly from the pump.
If it's not
+connected, the fan-related sensors will report zeroes.

 The pump can be configured either through software or via its physical
 interface. Configuring the pump through this driver is not implemented, as it
diff --git a/drivers/hwmon/aquacomputer_d5next.c
b/drivers/hwmon/aquacomputer_d5next.c
index a0f6a7e..e2e11d6 100644
--- a/drivers/hwmon/aquacomputer_d5next.c
+++ b/drivers/hwmon/aquacomputer_d5next.c
@@ -158,11 +158,13 @@ static u16 aquaero_ctrl_fan_offsets[] = { 0x20c,
0x220, 0x234, 0x248 };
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
@@ -876,6 +879,7 @@ static umode_t aqc_is_visible(const void *data,
enum hwmon_sensor_types type, u3
 			case aquaero:
 			case octo:
 			case quadro:
+			case d5next:
 			case highflow:
 				/* Special case to support flow sensors */
 				if (channel < priv->num_fans + priv->num_flow_sensors)
@@ -1709,6 +1713,8 @@ static int aqc_probe(struct hid_device *hdev,
const struct hid_device_id *id)
 		priv->temp_sensor_start_offset = D5NEXT_COOLANT_TEMP;
 		priv->num_virtual_temp_sensors = D5NEXT_NUM_VIRTUAL_SENSORS;
 		priv->virtual_temp_sensor_start_offset = D5NEXT_VIRTUAL_SENSORS_START;
+		priv->num_flow_sensors = D5NEXT_NUM_FLOW_SENSORS;
+		priv->flow_sensors_start_offset = D5NEXT_FLOW_SENSOR_OFFSET;
 		priv->temp_ctrl_offset = D5NEXT_TEMP_CTRL_OFFSET;

 		priv->buffer_size = D5NEXT_CTRL_REPORT_SIZE;
-- 
2.56.1

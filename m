Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532082;
	b=NBmd/Rgv6OgiY1NhRxwV5NkaIS0Zmbwj5DxLXwwOobEu2M0VFaKqATRbrugv0x3nhDse
	 U8hcy0R8jMpY+iYzfetDhqlNCV+wPrjUv/GVTdiNPYfbBe87s5ehUp9JRGO/UPMhyELBd
	 AIKGgyMxEWvRjMeN+r8TSmoj6RM8tZhh/3dBnJRokrDhOJEbpC9HkU/130OipvyqIKIfm
	 GQ6uCisaTCBegyKvJSpsnqGLOQbDK55SteYEvWSS2X32A8dWj9eFBzvFWsUK8IZriS8Y5
	 Y4VgMhWCblHX1ddev/bhkESZbvX1BLXOjQJqduptrh4EhqEIo18Tbb7e5qz4vXr/J8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gmO941GvGefadpU1Za6ph2yXnCXYcTLrQEd20mCjU5E=;
	b=Vx02wxnW/Shmmunw6cWB0maEq7JhSsNV/O0yDidfEzXnglZyQWFjOKs+sNyGQi8YyOA6
	 weoKQey11/9JGgMT83uxbPg7ZOLr20bEMeJEY+SouDelGfOG8Wc282sZHGX2Xi56j0Z8H
	 UddCD9Kkdy9PalLezB7BeL9KsJVw3ss6Y9NUeSzJ9wYm9huuNHsrzjx16EHhy6FcjjPTQ
	 eLjUAL51eoEqdCO52je1OzfuVAqWxjFcvSwBXCpfyvuiKrDe5NurslpkWV4ouYN+OwLv4
	 DsEiV5TKPd13gyBD4h/309jGlE+uESpIvqMiMuX0EWgTOmzf0j9VqqgWtxREZiTRT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baVrcg9z;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8194F606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 18:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8194F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baVrcg9z
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d543b6b6so7612907b3.3
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 10:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532081; x=1798136881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmO941GvGefadpU1Za6ph2yXnCXYcTLrQEd20mCjU5E=;
        b=baVrcg9z11mejyCzl9Xbwt9ebhiuQZUV0Oz7fkB76SA7kvLklVqNgZh5vxLVobSVY2
         wHHGfoZo8Bf0U/6xfjoCAW6jN+mtfRTCYFRrI9+9AkPtf+ZvdvehWKKBMBKwauhTabny
         KNkhZQ7N2eBlIc3c52B6A8Xe8/7AgproVK26pTiua+Z1KH16xj7N8aobJS0SIujPldfA
         8Z0eLokDcxqBWZP0eb26o9H/GeL6orCG24GHB8X1SrajqiNxEIQh7CjY24QAXw+/rzkq
         IvEsuppm7c2Jh+u8xNJwIvWNr8t/Gh7wX7o5FACWQvOusZKlRWJBxMebcakrhALwT7+h
         K7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532081; x=1798136881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gmO941GvGefadpU1Za6ph2yXnCXYcTLrQEd20mCjU5E=;
        b=CCpJHWTh5UEPP/+x9ZwQWPncISxA6lPMW3j5jCEUL4BKF3wE0Y6i3T5s+lTvZiadjB
         WOHF8VN/FuWOZ8UkYm2XXoJLrHIAcjQ7oeZ8UsOy9KZ2ZJ36hYeJJdVcdQjdrG6hUu0P
         3BrZs82irBeQ16I0aOrdAfD2Emew7Y7H0lH58dRVL8LcJSKM0pI1EERPausmtN/F0uaf
         zsPTyHIJXp+jY4DR8jOM1Q3VSvvfGoJJ3wETI+d5mGMURjHjj53eEtmVXgkNoTqg1U9L
         Ju31h658P6t/3pwQly1C8LXre4C2wnjYWTtVZ4E8nlZzlyM5GG13NaJ8mqBFAGmM3UdY
         k8Dw==
X-Gm-Message-State: AB4q+uHJ7Uxza/7eEBQXp5Fls2lswa2Qc44wBeTcW5zkj+bpmHiZi4PA
	puVBxsYoNki6qHhbI9Fj0zJ6qGNjVxXb/z0Wt7fTWh1/+jFIO5WA14SAoLbSsLSVl9Rc1g==
X-Gm-Gg: AZFdTZeAqHaziDdLR0VAdLr5jT9HYSWEWvxfCQPDPwhKE9ce02oYW+F32ilVIudp9OR
	HL4TNvENvUorK+VCF4EluMgjQbOTDFlv1SxLG9CiJtviqJSTtW0brJSSyR3sFRmdDD5iAhmmRnQ
	wXp4s7s5S4ekXFgbadq/oxVGsEuTInN7qTZ0gxowvohNowH5zJxBtEnJKPVT0Vn1EgEN/QXN0Kf
	lBufRJWLigmUF4YwdxxPKfYNvgOnM3u7ZRLtOgLE7Y51Fk4A2QfYyM1x+pSu7TTN97JCkgSCJjT
	ACTX2R4NuyunWN9jsRe0Y+mWMtrBuQB61+yByO2O5VJh9hXMW0FvtFM45Iv2oVnH70/3Yw8Kkia
	VWxPwFZYtOxvbAfVgAmrPv+mfEgU9Xb1CSpbEFgQ8XjFE4UyTAgYDPW28K1+7Itd4AVZB8D2TfE
	R5c9UzMPslVXFqlvxnV4MvRqvEGVHyBBuAjM4lLr7KhDnO+rXRGmlqS9mVFwDmSEexRo5JcpPF6
	UtgPYldW5QgiaVsfrljOI+2n7GwGQq3cVukxqJi6WNBvr3zu2Tb1zDIGwJV2aCb4CPC/jVC+b4o
	Klkw0vkiAt/crycD1/12chDrKnJSIUDQcxSBLGbr4hc7d2Bii/raRTU8EFD/xj0GHzOc+r9KtgI
	eKmMGg7hpTKqGFz9ZOdKuLgYZ3VYwUNZb/ecvnbKYTnk=
X-Received: by 2002:a05:690c:fd3:b0:8b7:ede9:5386 with SMTP id 00721157ae682-8b7ede9547cmr3737937b3.53.1797532081382;
        Thu, 17 Dec 2026 10:28:01 -0800 (PST)
Received: from yogaman.home.lan ([24.99.5.57])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8431065sm42071177b3.8.2026.12.17.10.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:28:00 -0800 (PST)
From: Richard Ahlquist <rahlquist@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net,
	savicaleksa83@gmail.com,
	me@jackdoan.com,
	Sergiusz Michalik <indivisus@gmail.com>,
	Richard Ahlquist <rahlquist@gmail.com>
Subject: [PATCH] hwmon: (aquacomputer_d5next) Add support for D5 Next flow sensor
Date: Thu, 17 Dec 2026 13:27:59 -0500
Message-ID: <20261217182759.304303-1-rahlquist@gmail.com>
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

The D5 Next pump can have a flow sensor connected to its fan header.
Expose its flow speed reading as a fan input, in dL/h, consistent with
the other Aquacomputer flow sensors supported by this driver.

Signed-off-by: Sergiusz Michalik <indivisus@gmail.com>
Signed-off-by: Richard Ahlquist <rahlquist@gmail.com>
---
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


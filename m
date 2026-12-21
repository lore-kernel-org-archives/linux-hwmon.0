Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848548;
	b=XUSgqQobcZTnr0Op2qIajNKTgtuoOLnvaNx7x4PsXVUax3Ix4kWnxyM7gHH3aSpgCdnW
	 qHbfT7U7LBvBVPiIcUxe6s2T+NGAVGxq21PsJ5KdPErWO7vcwY6r4T6DoGlV9UaGm/2hY
	 kMglOK5mneWn3RlKN1V5K+PGXtvAhev3FylT4eOAdOeeXqzZjcfnOAlmzrJBmDtPeJva3
	 xUz8hl4louxrKxtHk5luJF+kuzXZ7QclvVySdY2pgowtVLknmyfau4AGCfwabD+B75ofP
	 yKU2+vFuPx4rkA+uiGscmFJS0mc1uK7e69euhcE/fp6N2BqXnccXoS3GY6glMfsgDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vTH2t5NgJaqCTgO7i/Z1K1EMOdL7OK8NMdM8+SSHZAQ=;
	b=qzezABHQuEezFJR5+7MB8NJNPpxAqXgwbeR5c65rTgPO66irM/AFl0ydz+E69CC6FLcn
	 raxElUDxsCm4t414Ud76Dc2wvZKHLt1b3hf81YS03bjy3l1d8RDGve+GjEkWCTBlmMnyZ
	 YxDjDyCWzdDxeUZw0z08rGaQPGP8UM1Jcm71bcwjJAGeayGG7n3JFhypMkxnhMHeW8PUC
	 MFJVtFwSdNOO1XNgghoD9Q06Kb7RwwqaDdcntDfeMr5zpvcRykLGBpnTYZek12T27+abM
	 JSgLk3NfYbmfK0qvsWzxiNaOaPAzZqu+8sS1RjAo5fiIYeX31Bho342qcbszLikN4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o/6IMjX9";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B001606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B001606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/6IMjX9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so37854985e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848547; x=1798453347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTH2t5NgJaqCTgO7i/Z1K1EMOdL7OK8NMdM8+SSHZAQ=;
        b=o/6IMjX9slFjYleSGwY5EENwn6QmvvTHQwZrdd9kb1+g66JtzIbS0az1gvCTYM8bSE
         xmUdVTR7hWXlVPSubbXAMZyzzRc67CHkSZ0tBET7RR03+PI6SUdkX9gBP4R79PHkrWKF
         OUEeqXzkjJ1DgO/D1psPAnX1KAUdCo5ygsOIdhtZ5paaK6omZS8TGfWMXWwm/dB9h9mm
         0lA7NOY4UsNXp1WVgTek6oHlpK9/gQsvhpBVCsRW8kSeV1ynLN2zIUwLM0YxWhPbCvcn
         HmporlTUInj6KAtxIsI4kZH0WkzGz2uMoQsTxKW8zcU7B8n+pjpZ4Q4CsUZ9imU+8rsW
         pxbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848547; x=1798453347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTH2t5NgJaqCTgO7i/Z1K1EMOdL7OK8NMdM8+SSHZAQ=;
        b=tCBDdorjNnwd4+EagS3BWHfLTV6cg/sHhgP/Jq9xZ4uOpCvJS0D4h1pGpB5ci7gvx0
         b/rDBzQUJxoln88ihexWFRUuto3Gn/ADTAFFq5wDecLUgqTs1TkekeAVlcKfCTuBIUIU
         NieJSF343KpsljX/b8KOAux5EuEe5/04BBSh2EFaCm+xiuwhIVK2q7OALQOtB7+WSIx0
         nEB5UiVf3Lo9e3I8d5BLEhjQ3m5dYoVDK5v2fpnqnZMnjlbqyduaPJxecV9nRCJsIELp
         7Sp9vZAzaG38RCUrgBWP0N0CkMSrE5E9QLs/+TsQPY70CVt8CW0WqaEjsyIQLlbeV0rS
         Wcxw==
X-Gm-Message-State: AB4q+uHsewwQRBrNIIOXlQJ1DQyCS0Ym02qoDT+BzdBsUBf0dn0OmTqI
	0tSxfOWlKh17NDcTv+l73zRvjrcqTi4vQVlo/DSp6wWvRGJIk6H4zgrDr6W0u2LY
X-Gm-Gg: AZFdTZf8yr8LNuH1e/X8VsBDoM5gwgTi7+zMs5CYN5AXcRJUSbJdEpSVXCTqsD6m1C6
	M+iA+EvyH/87YfjZzE8fw3cyNECc0ieR2yIbIeLgtOt7Izx5JMQZ2riU9PmRzDK5YUJvitU/GKy
	yW48eXVNlMCQ9YKZht8U5pV5oCL83nYrDAn3aNTc8CTOFJ1lsBjbzEESnCaiGQlDRWHuT8viYAw
	J5AOT7IMISqLDNSwO3GAkJbAC1ZdtgAUxlPwSnIX3ygD0+n1yo8gn4tEEoOQdebQXX+Q/GfDq4C
	tdQHWtMImQPsK1NpktnKxH1p9LsaU1njzv+IRjylZiac1clLTPylSY9V1ipzuPrR9/WC+GP6CGQ
	lxRxaebgs4D5KRf4U0cMrPBy7vN+4t+GHJQQJAgtZkmYeKc7YulZVezUiHrP15jhSQ9Cve4uhvp
	3nYAlYgzyElpSgdblXpZDxbaHzp6ImklFyOnh3H6kZVHIgcz/BhDHtEryETd5eeIb67ZxjKzYik
	HJe2N6faKdwKe7J2mYF5NQmQcGSzoz4gAwseeILx/LpBc83fj46lP4B9fRrVs6ACliI0xGtebPk
	tZqaRiAmEGiSc28W2Svb+T/m4QKO+UQ+bLutTUNMGcqupc2CJFXQ/jUHQWUMysexAdQKjpOk8Eg
	IXR0EfryWtqWL7z0DgOSIJD1xlt8zeaQ=
X-Received: by 2002:a05:600c:8b66:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdb254e0b7mr108221795e9.15.1797848546793;
        Mon, 21 Dec 2026 02:22:26 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:26 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 00/14] hwmon: Convert eleven small I2C drivers to with_info
Date: Mon, 21 Dec 2026 10:22:11 +0000
Message-ID: <20261221102225.3299763-1-killallthehumans@gmail.com>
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

Convert eleven small I2C drivers to hwmon_device_register_with_info():
ad7414, tc74, w83l785ts, g760a, ltc4151, ltc4260, ltc4222, ltc4261,
ltc4215, hih6130 and shtc1. Each of patches 1-11 converts one driver
and stands on its own.

Patches 12-14 then set HWMON_C_REGISTER_TZ for the temperature sensors
that are used on device tree systems (tc74, hih6130 and shtc1), so they
can be the sensor of a thermal zone. That only became possible with the
conversion. They are separate so that the conversions themselves do not
change behaviour; please drop them if you'd rather not have them.

In patches 1-11 the attribute names, permissions and values do not
change, with these exceptions, each described in its patch:

- w83l785ts still used hwmon_device_register() with its attributes on
  the I2C device. They now live on the hwmon device, which gains the
  name attribute.
- g760a parsed pwm1 with kstrtoul(). Values above LONG_MAX now return
  -ERANGE; up to ULONG_MAX they used to be clamped to 255.
- ad7414 and g760a ignored I2C errors when writing a limit or pwm1.
  The write now returns the error.

None of these were tested on real hardware, I don't have any of these
chips. I tested them in QEMU, as discussed in
https://lore.kernel.org/linux-hwmon/b3513b82-e8ba-45d7-9f78-dd490ac61597@roeck-us.net/

- module-test.sh passes before and after the conversion for the nine
  drivers i2c-stub can run, with the scripts from the two module-tests
  pull requests below.
- hih6130 and shtc1 use plain I2C, which i2c-stub cannot do. I tested
  them with a test-only stand-in that answers their I2C transfers from
  an in-memory sensor.
- For all eleven, I dumped every attribute before and after the
  conversion and wrote a set of values to each writable one. Apart
  from the changes described above, the results are identical.
- The thermal zone registration in patches 12-14 is untested, I only
  ran them without a device tree, where nothing changes.

The notes in each patch give the details.

Guenter, the module-tests changes are in two pull requests that are
still open:

  https://github.com/groeck/module-tests/pull/2
    ad7414: the script no longer ran on current kernels; it now uses
    the common.sh helpers and also tests the alarms.
  https://github.com/groeck/module-tests/pull/3
    New scripts for tc74, w83l785ts, ltc4151, ltc4260, ltc4222 and
    ltc4215, and fixes for the g760a and ltc4261 scripts, which no
    longer ran either.

hih6130 and shtc1 have no scripts, as i2c-stub can't run them.

Darren Horrocks (14):
  hwmon: (ad7414) Convert to hwmon_device_register_with_info()
  hwmon: (tc74) Convert to hwmon_device_register_with_info()
  hwmon: (w83l785ts) Convert to hwmon_device_register_with_info()
  hwmon: (g760a) Convert to hwmon_device_register_with_info()
  hwmon: (ltc4151) Convert to hwmon_device_register_with_info()
  hwmon: (ltc4260) Convert to hwmon_device_register_with_info()
  hwmon: (ltc4222) Convert to hwmon_device_register_with_info()
  hwmon: (ltc4261) Convert to hwmon_device_register_with_info()
  hwmon: (ltc4215) Convert to hwmon_device_register_with_info()
  hwmon: (hih6130) Convert to hwmon_device_register_with_info()
  hwmon: (shtc1) Convert to hwmon_device_register_with_info()
  hwmon: (tc74) Register temperature sensor with the thermal subsystem
  hwmon: (hih6130) Register temperature sensor with the thermal
    subsystem
  hwmon: (shtc1) Register temperature sensor with the thermal subsystem

 drivers/hwmon/ad7414.c    | 180 +++++++++++++++++-------------
 drivers/hwmon/g760a.c     | 159 +++++++++++++-------------
 drivers/hwmon/hih6130.c   |  99 ++++++++---------
 drivers/hwmon/ltc4151.c   | 147 +++++++++++++-----------
 drivers/hwmon/ltc4215.c   | 226 +++++++++++++++++++------------------
 drivers/hwmon/ltc4222.c   | 200 ++++++++++++++++++++-------------
 drivers/hwmon/ltc4260.c   | 156 +++++++++++++++++---------
 drivers/hwmon/ltc4261.c   | 214 +++++++++++++++++++----------------
 drivers/hwmon/shtc1.c     | 128 +++++++++++----------
 drivers/hwmon/tc74.c      | 108 +++++++++---------
 drivers/hwmon/w83l785ts.c | 228 +++++++++++++++++++-------------------
 11 files changed, 1017 insertions(+), 828 deletions(-)


base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.53.0


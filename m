Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408960;
	b=z0qmWaKLkrblkuQmmE8FXvsAaeLj2iDooLmf6vGfuNgQcETk2xh5lmzy87JZVb1Jqspo
	 f2p5+9bg0QrQmAb1QU6vQjQ24VFzbL7q+URcsdkduCER7t1bVS8lrca7lhhmmM4+DUlBe
	 96rgiByBMfLJTBhB7XqK0sf36ZgJzJwuQIQE6zljypNHtwr90ygf75tlvXaV6jdDWBhJl
	 vM3eQbL+aHV3yLSLNLrVZvAev3N/zgYgrqCThQByIt7zs/wSVeG4QmVuyiHskBhYm6Y83
	 qlWqFA2hgKzFRJeqWiYWYM+EcpEJDQAxf67XXSNPRXZp616nGJpENEtXjlpJmyiZkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZt0ziX6uQPUGl37FTqSI5Vej+hVXcQQ3cFOPTz4rRk=;
	b=jn7r+GMT4+MziUA9zICMpIOg00nUKbTcRG4/ZN/0VhR0Ni1XidT7nqRM6yhsDg52aKRY
	 g428uoL+Hl/20jt3bE95wDwdaBW7uih3iLriU5ITTTTfaNtb2VMTnBUCmo/eiOaPWWEb7
	 A+M5HwmTxyed2udzQglacuq5Nseirw+kYZZdwOD4EmaPBklLwTVgq2JcWN5hQkaTuW8+5
	 yO4p3z9JBDd+BT1plyMkR/SpLexrlPJtdhUOw1u9Cpki1+1PX50NtFb/fSbQEyoA3DGC+
	 UUEtAg0XEuGhy/qPiXLQ+AZWfVBcVaunomLKMaWAidQKb5i1Jd0i0I9eCYllxaY/aAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhZkeCUr;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C28606A31F
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhZkeCUr
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so34553375e9.2
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 14:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408958; x=1799013758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZt0ziX6uQPUGl37FTqSI5Vej+hVXcQQ3cFOPTz4rRk=;
        b=hhZkeCUrtPQVuYt5aaKK8yaz+2lN4TnxEQNAw4ZVFkkL0IIvX8Xnr4L7e7RsCgTmnq
         QSIVCcRRC9jjGzg7rAusO/NfquhlDs04Fo8V7v5O6/L8+qUFPCzmtCcpVrU276G2cIo0
         3vb2rCTiwo15w9OAmuQSOb5fKDTORWsoBkqguUXIYYhqHavlb31XcZ5JhRVr1mleK39x
         gbVIwilSk6SDul9EchFazHJBQbFKTmr0cEyGWFX7M5O0LFCxNp2zFvgKu9bTzUJVn5zD
         RLTk6IThTQir0pu/zWo4MpA6VaPAajinJ3rrMAt7UETZGeRKGbNsoMjLiPJ4uc1JtM8C
         ZoHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408958; x=1799013758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZt0ziX6uQPUGl37FTqSI5Vej+hVXcQQ3cFOPTz4rRk=;
        b=WXySNxG8u9OBgYJ+c7nK7r0UZN//rIc26utJZbSm3AZ55xgfsQpbjgzmD8HTi0ABOB
         hXtCIt32sPa0ar7jmaZS015SZqK1qGqlK1R79GyKyRkIIieNc1lbgQtuzRVwj4oVpDIh
         8gr/gfUwwV2o9XrJDQHHaJaZ6bAJJcxF8/cgNjTxgKuxIlWvDow29Exvy7jqDaOZv0MR
         9t4MX4fMUGUUbUGvRiw4YsqRijaBhQ5FPymk+EbCj+ZHVzrEnyksh5PxVZQ4+YvPzl0/
         pvhe3k00mA7JwYFHZuZr0K1cd84REjOK/wUltjydBMALDVehQ7joat3HhWx+P/yIW8VF
         b1wQ==
X-Forwarded-Encrypted: i=1; AL+hErGlNXVMLU2APs/uLLMP73AIAtJqZqBrhX2FsOBrDUIPXKqaCri8TT/An3hwHab2/5zob51gxEhvqidVsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMsQm4ffQl4c9uTr1z4LGumXSg4Jq3K/BqEcEwn8JULbivPpIl
	FtPebsYUsmbAiwQ6SUIflQn2bkqZ6U5AyJU0Rm7iWLCYED/XRhV8FNjz
X-Gm-Gg: AZFdTZePaDqKWR55X6WwUS510ELnIgjhE0XEFkE7PRFBWBg5t/3kkk0gS5EQkYXizMD
	XodT6os6DOLOvWqlvHD+plR9dJZnkEtqsGbF5A/Gn7h9pPKgjET8FS6vv3+d2pSgYX1ymuDKD/t
	dneeJ76p1OnwkhbOuhtDSK6X/RvlHKDXWq2GSB5Fjaz75HMsit04Ch7C16hLt1hGdEZKJmQkb1D
	O/QhudxQ2EKTAswvSeMWAA8weEj9mtGf6suUtO7nwA7IeBvHORMEDlV70Y8dx7aSy3C4cokJGPT
	Y/TFZqF6HXyTvucE6rXy4smMizpaR5ZgZRU20a97ZggwaLij92D3Wo7M3zEktPyrz8D41G28nij
	dZDUo8oTqjDYqM0kWnLxYe7V5VgZlNanLlvtdOxLsRmiGTQWYXDpbTKrdSeZAfe6msM8nUWiA9Z
	mhk3zQfTCp5RPus7qSbMoKazYwGmzh1UFM6ZEBpwK51H3Xy0Dg87yM8yR8XVvk0jNaeAvshwV9k
	nz4JfXDQLnNSjcBNm9UcMQrX8o50lyNWN/k/HbriJTcmiD675maLtH+Arke4djmUETHEgDim9ql
	8Ps5JvX76srBBuAm2JRT9feZ7s3jpForlOX0VmoAFYclF2IGeHfuNWydQEV1B5p2vmeX4Jnnt/G
	+VFiYmiRf/oFTpO+6YIuuO5SINkoLfEI=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr213105045e9.22.1798408958233;
        Sun, 27 Dec 2026 14:02:38 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm249213425e9.9.2026.12.27.14.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:02:37 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 0/9] hwmon: Convert nine more I2C drivers to with_info
Date: Sun, 27 Dec 2026 22:02:27 +0000
Message-ID: <20261227220236.12980-1-killallthehumans@gmail.com>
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

Convert nine more I2C drivers to hwmon_device_register_with_info():
ad7418, ltc2990, sht21, adm1029, thmc50, emc6w201, ltc2945, tc654 and
stts751. Each patch converts one driver and stands on its own.

This series and my previous one, "hwmon: Convert eleven small I2C
drivers to with_info", don't touch the same drivers. Both apply cleanly
to hwmon-next, in either order:
https://lore.kernel.org/linux-hwmon/20261221102225.3299763-1-killallthehumans@gmail.com/

Three drivers have code that runs outside the hwmon core's callbacks
and shared the driver's mutex with them: the eic attribute in sht21, the
cooling device in tc654 and the SMBus alert handler in stts751. These
now take the core's lock with guard(hwmon_lock).

The attribute names, permissions and values do not change, with these
exceptions, each described in its patch:

- thmc50, emc6w201, ltc2945, tc654 and stts751 did not parse all values
  the way the hwmon core does. Some writes of very large values now
  return a different error, or an error instead of being clamped.
- ltc2945 now clamps limits above UINT_MAX, which it used to reject. On
  32-bit systems, a power reading above LONG_MAX (2147 W) is now
  reported as LONG_MAX.
- ad7418, adm1029 and thmc50 ignored I2C errors when writing an
  attribute. The write now returns the error.

None of these were tested on real hardware, I don't have any of these
chips. I tested them in QEMU with i2c-stub, like the previous series:

- module-test.sh passes before and after the conversion for all nine
  drivers, with the scripts from the pull request below.
- I dumped every attribute before and after the conversion and wrote a
  set of values to each writable one. Apart from the changes described
  above, the results are identical.
- i2c-stub can't do the plain I2C transfers for eic in sht21, or raise
  an SMBus alert for stts751. I tested those with test-only stand-ins.

The notes in each patch give the details.

Guenter, the module-tests changes are in a third pull request:

  https://github.com/groeck/module-tests/pull/4
    New scripts for ltc2945, tc654 and stts751, and fixes for the
    ad7418, ltc2990, sht21, adm1029, thmc50 and emc6w201 scripts, which
    no longer passed.

Darren Horrocks (9):
  hwmon: (ad7418) Convert to hwmon_device_register_with_info()
  hwmon: (ltc2990) Convert to hwmon_device_register_with_info()
  hwmon: (sht21) Convert to hwmon_device_register_with_info()
  hwmon: (adm1029) Convert to hwmon_device_register_with_info()
  hwmon: (thmc50) Convert to hwmon_device_register_with_info()
  hwmon: (emc6w201) Convert to hwmon_device_register_with_info()
  hwmon: (ltc2945) Convert to hwmon_device_register_with_info()
  hwmon: (tc654) Convert to hwmon_device_register_with_info()
  hwmon: (stts751) Convert to hwmon_device_register_with_info()

 drivers/hwmon/ad7418.c   | 249 +++++++++++-----------
 drivers/hwmon/adm1029.c  | 253 +++++++++++-----------
 drivers/hwmon/emc6w201.c | 445 +++++++++++++++++++--------------------
 drivers/hwmon/ltc2945.c  | 385 ++++++++++++++++++++-------------
 drivers/hwmon/ltc2990.c  | 101 ++++-----
 drivers/hwmon/sht21.c    | 124 +++++------
 drivers/hwmon/stts751.c  | 343 +++++++++++++-----------------
 drivers/hwmon/tc654.c    | 396 ++++++++++++++++------------------
 drivers/hwmon/thmc50.c   | 377 +++++++++++++++------------------
 9 files changed, 1305 insertions(+), 1368 deletions(-)


base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.53.0


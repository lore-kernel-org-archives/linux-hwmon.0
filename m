Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894267;
	b=J50tNs75hs1OHRZqjynbd1EZQpRUTEJA+Ch/iDPJvFFBkyW2aEEyC5RabNj1qou8MnXw
	 OSB9iK4qVpvXRkvJzuFaxTgGOCI2kGU7D6+crnw/eXcEO/o/M++i3k2M2Ikg6Eni+DwZw
	 wzMDlJg/OcpvYkylpJn2Td0J36meHhJoVp2DEjL55+BbTLSPES8htWIS8olbEcYFhcG6j
	 H595QspXGLejJdGf46OEktn9+7DHrb76UbFeRkrbAJop8XdO9SumODOzyj5ndLj9pRzYB
	 TCdoNfJIGAfxHwThhHxBjH/EAJaYN4SUQ813lNDUNujuIxerbNAlEiJZxzi6Zgj2p0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IcEkbW7IffVmCP7w/h0aYQB5HnHW3Dyi+Zq2C0vo0/U=;
	b=cA1Ljf1OLD+CYX4PWA31dVIPAh/iwNBEtYm/+9c2Arwddjqgtcwa2s+5+JxzU/1jpCOU
	 dFjyhv3EE2Ws7RzjG4R5GAsDNMBNLsQFgsr8Zqe+LtX/wmXJmdccVqcvVReJ2c1w1th72
	 haWVST/CsXNJO533PxLHX9x0JrtMKVVunK5FI9f0FUoDQhz4x35bIJEDt9I87GZtymOx8
	 Mgow0QkG6KkpPRufBmmOJKNpl7g5dF/97NyxzAWOBx3oJMYXoTkeJTmNVOSCPh6qGx6ZH
	 J/MU05RtOP9xykrVk++VGJ8FIavOQITBw542q8h7JBi2rapXDYMwpYXwrxctumxctlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU7FcdZA;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F359606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 12:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F359606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU7FcdZA
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so19810695e9.0
        for <linux-hwmon@vger.kernel.org>; Sat, 02 Jan 2027 04:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894266; x=1799499066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IcEkbW7IffVmCP7w/h0aYQB5HnHW3Dyi+Zq2C0vo0/U=;
        b=PU7FcdZAQ/4SsGfT3duwaymucodf5U64jLZhzJWuOG54KR7UObMMBwJAMieADzj6Dg
         AzqsJqPNYP+uk0E460XCi9N5JlDsUJMRXG0CHRpHq4HMKIu0Rl4ekv5CL8nezZAK9LGG
         zQCLtQMFRDwbRGuY5c+yXT/gl+jY0Ft0KOl33ouzHVomhK3lSH1dBLUWkiliG8oiZC+k
         r2S1GVqzcPv8GlG+PlX0XHtOArWc8ybxDy5t6HbGOe+vLfpWhalGTMrSpZSmX7tDuOJR
         HH7EAQQXJQDlV6ioYP+JyZRhk8lB8CuxTmdzR1LPtL3t0q9kX3MYk10woc7jMXP8pPKg
         TaOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894266; x=1799499066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IcEkbW7IffVmCP7w/h0aYQB5HnHW3Dyi+Zq2C0vo0/U=;
        b=kFFQu096/3kuIKnUl0rQs2K1Aj2DAXjP4MrQ0607zMS2m6OaScgBCLM8E7O8vu1Zst
         ls+xPcrNg/+x6QNAiXaXaYjBzOzHG4T7F2Hli/vv1jn7cS9GiSHBQ0kn/nSKKk28zMCq
         co3u5VwdTNGPkM6GePk8wwcLUAvitFwKgx2xH0JWse1u1E9wjWITsalzspKRx4XtYPQ+
         zJEqNRGnI4wx8/J2i/TvRFJfclL3phQ+H4upAaOoDS1drq32TcapCa6GUkbHvykXwGnQ
         TbSn8zdxu33z2hs2OC6jnrYy7egYuYC3GeUNquNZ+I/FaHH/nJdJpI8MgktpAqyrG7Dh
         4W5A==
X-Forwarded-Encrypted: i=1; AL+hErEwlh0Onf5z5IVLF8VRRWFbmAy/KPE6rtr+NBf52twOpXaFXg9cQ9V4g+0utHAGRh8TsAX5XGFj8YJeEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEU3Hfl77AgJ9KaQDL21fun5r/fzAreCpOml+IBPxY3CLAPTaWw
	ENlLfm4LsA4laoEBOBPQiVgd0hnaIsooSpFA2wbcR0SwNj25krd/P6fv
X-Gm-Gg: AZFdTZfvxuItRODSo1mtyALg0/nKiMNf0VPA0byEle+uYQnUZUrit28y55jKfgSS6RC
	mFs81lqwW7T3IJ47jij3n/hdYmNalWseFADBWxpwuqht5kp+mzb0xhEZs7ObcitLogL5L/8PoPN
	xwIev4BUp2yUE/0OCCOsjeI3D3hJ5ZegwqdcbuJuGylqt/zI8w5J490cn0UgHkeduJFk+XAXhxR
	R9uvAKgTxhrXFRJ+IdRhM2aX7Ql0Y4urDOCQ4CAloU8xFUEmXq2LutXyl7lvJHBGhuHhfCpTqTG
	A0LweZoAJ0Q0l+riEkCGMZf4eWwihsoIkErXjqudUiC2cW8WXHjr04BeCFisFm86u+wR3utMQil
	yTyQnvJiTPP7+tjfJRdpSiIqxnpvYKbHQmOKGP0Bya7RSmUwS3VhxamvbHWtGMG5CpuKou9B34L
	K/wy3u4MI7Pn7TSphQt5E+oQhcitB3prsQKeE6i2tno41Pw0uUryL8TYIKYDPyiqZk6kUFm7W9S
	4dNul3VSwIi4gRH0CFK8aKMC2qbwByFVSjTG4lFl6BOuN3r3bjH7IxTdHdeKanxP/85BJTl0M/Y
	DYVSx7rj9oUaf/FVrehr1ACil2zquy3hf1yikZ71e0KpDyKLjYPFqURC9hQclltAvlS/7FgaZ2V
	Zb4ZlUwCP9Ddaqy266iRkQc9mb3mjIHo=
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr421892335e9.9.1798894265757;
        Sat, 02 Jan 2027 04:51:05 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1096087385e9.4.2027.01.02.04.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:51:05 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Darren Horrocks <killallthehumans@gmail.com>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 0/9] hwmon: Convert nine more I2C drivers to with_info
Date: Sat,  2 Jan 2027 12:50:55 +0000
Message-ID: <20270102125104.2102959-1-killallthehumans@gmail.com>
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

Changes in v2, after the Sashiko review of v1:
- thmc50: Return pwm1_mode without updating the cache, because that
  clears the alarms.
- thmc50: Update the cached value only after the write succeeded. Do the
  same in ad7418 and adm1029, which had the same problem.
- ltc2945: Reject limits above UINT_MAX like before the conversion, and
  mention the lower maximum on 32-bit systems.
- The other five patches have not changed.

v1: https://lore.kernel.org/linux-hwmon/20261227220236.12980-1-killallthehumans@gmail.com/

Three drivers have code that runs outside the hwmon core's callbacks
and shared the driver's mutex with them: the eic attribute in sht21, the
cooling device in tc654 and the SMBus alert handler in stts751. These
now take the core's lock with guard(hwmon_lock).

The attribute names, permissions and values do not change, with these
exceptions, each described in its patch:

- thmc50, emc6w201, ltc2945, tc654 and stts751 did not parse all values
  the way the hwmon core does. Some writes of very large values now
  return a different error, or an error instead of being clamped.
- On 32-bit systems, ltc2945 reports a power reading above LONG_MAX
  (2147 W) as LONG_MAX, and limits above it can no longer be set.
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

 drivers/hwmon/ad7418.c   | 250 +++++++++++-----------
 drivers/hwmon/adm1029.c  | 261 +++++++++++------------
 drivers/hwmon/emc6w201.c | 445 +++++++++++++++++++--------------------
 drivers/hwmon/ltc2945.c  | 388 +++++++++++++++++++++-------------
 drivers/hwmon/ltc2990.c  | 101 ++++-----
 drivers/hwmon/sht21.c    | 124 +++++------
 drivers/hwmon/stts751.c  | 343 +++++++++++++-----------------
 drivers/hwmon/tc654.c    | 396 ++++++++++++++++------------------
 drivers/hwmon/thmc50.c   | 391 ++++++++++++++++------------------
 9 files changed, 1330 insertions(+), 1369 deletions(-)


base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.53.0


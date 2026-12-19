Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697299;
	b=uolJXLfZAyeMlMdQHu2GuIq1K4xgn3B+Vfzrifee+vTsFINpYveTlFvdA/1bmTQSQvZy
	 DZoyGDRcKrxciZhwaRsrcN358vyuJcpPVGyXcsm/qTCoHOGqA1chIFSACYznvBhg7Bavc
	 bClQEruJ1rjRcTvURCfxxiV7zwPFa9JNRJnEM7ECTvTQDkyT2FjDaqn6o1jQT+sndDy6/
	 dyWkGF1QzsSEFu5kb3dSUuql1SALSLDNrySgiUCLoH+377cmaLo2fIVh3kvEFWae79oq5
	 6aUNTAniOpZnLAf+GbNUt6aYgEydPcrri4+O2Xg6i6JEgVLw+E727yQ2n4VeZEVIJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
	b=tRxU5Q+Wf2gD2prTBMrytw92oX/CS3j32Ogl+8z9GdmULr+qskgeorULDnctAnZ4i2xx
	 ARL1aijHvqk+PZ5C3UBnNPoFwXUkdO6fXwnDVef59HFIgPewYSwq9UmrXbRSo7m0NcQCX
	 3EQlRV1HRa5h27ySvQw8gl6fbJhbYOd2cCphSIUrARleE0/9dSVNhM05HPw2aLvrbeSTo
	 8f5xfZ2ObsfXKsHd9/DPN83HfeCVk5l9N/r5j62dgolmsrL2o/R8VQG3iClIXP/21j/T+
	 FW78+u0f4utPXazBpRR1e+nN9G7Eyc6gULr3s3T5sum0sxcB/7J/xMPSdLIjD+LGyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887FD606A6BA
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 16:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887FD606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952e8420bdbso1375285a.2
        for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 08:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697297; x=1798302097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=QbEHSWRQjIioKTWMOThgH7qIhCyEpBcrm5xWwNT9iO2QFEu/lZN5y/yYP/jnYxt4oD
         eWyW6Oej9I3guofwCwlBK3HFGIWWu4LxQnvtuq2fyECABDBZoRoUBn6TaDb2DZ9WoYPa
         hUAMKxN/GPnIKn0941tjZOc6MpUZ+pypNYEk1wrs+1kg/DFJkl9S403oz2Q+0KME8uPy
         fBut1dU7Wt1Q4CPE2C8CaxQ2A6VB8IW0mvSA90SVwweepksboWdqSVvU2LKB1LiL7ihY
         nGy9E0MkTxFr8T4Obw3719iyOL3JvtR3ZwB7xEv90MDbcA6Hl1o89jnYQ9OKoulI/C73
         A1xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697297; x=1798302097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=Sx22rlPsNT+HSlLTFsNs0j6NG+28NfhaJ7QLXLlQ/VEd/D8feIKBmZDRfxrY3tjyY7
         hxAy2zomjJuoDAaqA+XukWJpGRU+E8MTg0vmeatwWJYITvbmceaGpUXiTHNKkaDCM6tt
         Aa7FlNoU3jdm67mvZc0v7kOxZQ4qrUgfxLD43YBPnV7eS7joYvIpHhK2nB9csgCBbrpV
         wsxBKOZ8XmYFHWrqsBJWnCAevndOOTabFM/7tqYoce0TN40j/9r3kOE4aoee8ZJLqW2d
         6OoCPRf317hz6o36JTM/HXUkACBWkCRTuHarigjDMLmay9/T1ILMYHB8LP0Wc5Ylzrdn
         AtsQ==
X-Forwarded-Encrypted: i=1; AL+hErHZwL6g76CGt2j/GMt5m5gwW3hlmH0xyyokSF0LCAR20VBgtv+91vKxNaqXt9f5bHC698oWdttxESYf7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnzghZDsouMJzrCViduJqpggur5qRUKBI0w1xTIgIgZKptjSAm
	42AxkGQNvWYjFNJ06tlUgR472gLbD9SPIqqnmtwnzMOihjCHRVwk0ifK
X-Gm-Gg: AZFdTZf5f2jU6AhtP8VKVgSb9UXME5rKGjrSyvRgmW/Hgs5gVc0oZIaCtj8lcJsvkJa
	DCqZprMEJN1pan3I9b9gBmjOviJEyMrvEYShvc2LLMdqNjIRTofcNJtx9dmUtey8WCQlqJhR44V
	9v9bg8hbUf5es4W3cAcY5kIsh0bpfRGM0WBDDR0ydc85dLjvmtth8zTafbin+sesZGdfMyMjHHR
	YXLMDXyVz7C3DDcnWAneSJqiT3ERaRwjQ44Cw6l5oHcbHpyR5A+k1UYYcTKBsHd+MrdqsHhi5ms
	hIeCBjjCAzRCGCR+TYA5ri0I+4YKykwnuSfiNxxfBtgrbCLIsFdGEggHC0s6q8ShzgyHunWHe/Y
	8CqDjrMzQ+akTyQQSqgJiuugYHWa6h/mL23z/VfFgpofM67b27pm+3bRZUMaDgmzG1YdnsY+Hel
	IRPJkpU2hNbQrio4DT+qvhqX5lulSVmPdWr1L8aoL5hWf9sCnsTqbyUNAfiNPVzdz+EwV5WVOKp
	iVxA4vy4zfD9Qr+QyMfIXOWAO/M3WNJUOptVj7KX+42T5ElS2bSM4UdH92JaEUbGsruuq7u3KaE
	Igy0fD84szkcLbO0xUq4tbxSo0yS4mt9QYDnowi55szAewXgEY3JXJOsNdbsoWffK1cc2FSob9L
	U
X-Received: by 2002:a05:620a:7001:b0:949:7dcb:c7af with SMTP id af79cd13be357-951dea60d44mr368850685a.64.1797697297306;
        Sat, 19 Dec 2026 08:21:37 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:36 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:20:59 +0000
Message-ID: <20261219162102.25791-1-pmazzini@gmail.com>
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

As Guenter asked in the HWMON_C_REGISTER_IIO RFC thread, this is a
simpler starting point.

There is no API for kernel drivers to read hwmon sensors, so e-paper
display drivers, which need the panel temperature from their PMIC, look
up a thermal zone by name.

Register the voltage, current, temperature and humidity inputs of a
hwmon device as processed IIO channels when its devicetree node has
#io-channel-cells, so that consumers can use io-channels without driver
changes. Only polled reads are supported: no events, buffers or other
attributes. Then add #io-channel-cells to the SY7636A binding, after
moving it to regulator, where the TPS65185 and FP9931 ones are.

An earlier version, using a driver flag instead of the property, was
tested on a PocketBook Verse (B288), where the e-ink driver reads the
SY7636A temperature through io-channels.

Patches 1 and 3 are for the regulator tree, patch 2 for hwmon. This is
based on regulator for-7.5.

Pablo Mazzini (3):
  dt-bindings: regulator: move silergy,sy7636a from mfd
  hwmon: register inputs as IIO channels
  dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells

 .../{mfd => regulator}/silergy,sy7636a.yaml   |   6 +-
 Documentation/hwmon/hwmon-kernel-api.rst      |   7 +
 drivers/hwmon/Kconfig                         |   9 ++
 drivers/hwmon/hwmon.c                         | 138 ++++++++++++++++++
 4 files changed, 159 insertions(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (92%)


base-commit: e6581ea5f055e3bdbe2d8333c477f8c4f939e49f
-- 
2.53.1


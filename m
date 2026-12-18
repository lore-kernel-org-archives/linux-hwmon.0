Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613897;
	b=iXL0b4gRkYkBiuC5hUeaodiSObqFqsXDENbLr1J9tvErkqEVZhfyTQX6Vt9mSsOYT71f
	 o0ktJbhby96P+hmK76/GXhkaLa8eu2YKOjtQqOSS7oHJ6Oy1kuvClHFwXy1EhIfaPCeTl
	 nzPEA/ludwpV5t+3Bb7tp61JqOtcL9n5TmYILTV58yKhtVHD47uDDct2rAB9KJWaFRKlR
	 OQ208pULagIhfjv1G7JdSHjFhydwDWugN8UwkyTRyjXhBnsnVZSyTcVa/BPggD9Qip8N5
	 aH6E5Irq9iR0EA9MsbaplvlfWfFfQ0dGoJOpvcg6zU7kSKKRlfd3A4JhLuZJXhJyWow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613897;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5Xy6MfcMGSthrtXCVcCde4UKgVEjjvYuj668LSTMw5g=;
	b=IgPQUKUqspi+L9SRji8iklRzLb7jm1E5ykBFtvkkCV9m8Z916U1AW8VY1bmIAPG8fC7s
	 OdG+QwuI3+XVF6takuGBe1RtCPTzr8HY3UI4qZlfOW++nGoO+FXXmELF6Zftp8OEnY9l5
	 e4WszrZSs1rpEnPzG0rDn2uYtu/EfcT25Z7oIjbV7dhLH3L4MVA8eOEM09FpwfKdoLdLd
	 qgvtS2uoTAlvgRQ0hnrck9fVObFRSbwdxLTj1WNwx6oqLPYyICasgPeIlCgt9imjDuMj3
	 87QzsJeRD/xF18pGSFYU4y2SMqDCzC0mYhS8dIL5fFNMPIMT4Ti59owQCRvRxyjfxQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZqgHEP5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DF5606A32E;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZqgHEP5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797613897;
	b=3QocGvJ8KI5yRkTEG+HcLpXhMwUXznFQC2iCN1sgXlc9JSlkEeeofIxKu9q8NVCGfu/y
	 xyH4aVu+GZPr8LNd1epK25WkuJk/sVhJHgktziIYd1fl53wWZOK00MsUFPTvlv2YG2nJ3
	 RCMhjb/MpU+8+MEWps5upq9iuAPtY2DKnx3iowjoYi6YjsSqL7RQ12VlY1nCXqkdbSKd6
	 6taLFI+5mWh3+qvVcS3zKYGwWbjmOrWAztcV8cxusx15lbXuVf2bqEvzirkfYqtzOfDZl
	 dVGN+/1nOBSd5gwMpMOqvTIxFQSABTbZMUAQc2E6VwnIETulvNI4wICkefk9FMUVuZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613897;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5Xy6MfcMGSthrtXCVcCde4UKgVEjjvYuj668LSTMw5g=;
	b=YpZxdXZCeZ7VfVnwAxIFeXdfAW+HrfYdmH3ehzKeljZR1MBgDdy0mq+A2TAR5fD8RpHY
	 On4B2AElpPUinwjOuiODE7dobEeqv0Fr2dgnLMcmr0PRu/y7MAz6B5H/ocXsz31PDcGAx
	 FQtpU8aNn24p6XAOy5afxNIAV//IxIss6cEy13foSdUVQtiH4CB3/UvS4GY5EBiesd+ab
	 iw4RD60KwuhSZH5gWvmscTbIdolG7xKElZ1okYKaL8jpTlWLWB5zRzfn0BNTpYqYRuPAn
	 YzEWSvoDOAUHsKZ/MHzxLY+1thaIysiEeHTfntdyOENQ0XgS6uxEAJEKF/nf+f1KeoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91EF01F000DB;
	Fri, 18 Dec 2026 17:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613897;
	bh=5Xy6MfcMGSthrtXCVcCde4UKgVEjjvYuj668LSTMw5g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OZqgHEP54+dHAhZdWhjQZkgMojKh5jNcdoFpNkbK5Rq7LS9Y//LMNxDtCTD2sEyy2
	 JNPIDncAOde2gkv/qt2JSlRaXgjVTRwRD57KwLXYKCKmTCiCpLO+/piKU+hlkCZstJ
	 wA2SYYUZRZ163JomIJWR5hBv5ooBkRpTGjoXAAM52QaKqjFHDr65vF53Jkfo447LKL
	 nG/0MquqI2N6FFBjZo/itEv8N/Yf+uopn2Azy13pkQJlj+q+L9DP7JajSeJRDDlX+p
	 YScecwh45xkHlcfiS993CPco9HVw0OnI3t7Qc0wL+SfloXkmbgVxz2qLy1z+OCZ78D
	 dk1VPLfYU/6AQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5BB0553FC;
	Fri, 18 Dec 2026 17:11:35 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v4 0/6] hwmon: (ds1621) convert to hwmon info API and add
 DT support
Date: Sat, 19 Dec 2026 01:11:36 +0800
Message-Id: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23N0QqCMBQG4FeRXbfwHLepXfUe0YVuZ7kgzc2kE
 N+9aRAGwbn54f/+M7FA3lFgh2RinkYXXNfGIHYJ003VXog7EzPDFBUgSG4CKAQ+AgcJ2igwKQn
 BYv/uybrnunU6f3J41FfSwzKwNBoXhs6/1mcjLL1/u/FSTmQJBVbS1sWx7/e6u7FldMQtU1uGk
 YGBqlTa1lmJPyzbsnzLssisVFYV0mBuxZfN8/wGLyK2gx8BAAA=
X-Change-ID: 20261215-ds1621-v1-151cd61d0e44
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797613900; l=2215;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=HiMTIzNzFftgkpkGEPbJz03e27/dwwNhzjNOKznToWM=;
 b=hdcX/ziTwbC8K0K5kJK004r5eIEPn6A7t0CfjIsDKgW/yELkAMdPoINmacaGdtTHOapx1tOEJ
 D9AwWRn21vDCelbfCqOWm2Kkmo7bw0mC6qv+Ze38q9lokzDh79OO0oW
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

The DS1621 is a digital thermometer and thermostat with a thermal alarm
output and nonvolatile TH/TL thresholds; the DS1625, DS1631, DS1721 and
DS1731 are compatible variants.

The first patch adds the compatible strings. The next three fix alarm
flag handling, I2C error handling and the wait for nonvolatile writes on
the existing driver. The last two convert the driver to the hwmon info
API and regmap, and add devicetree support.

I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a DS1621
on i2c3, including the thermostat output on a GPIO input.

Changes in v4:
- Wait for NVB before nonvolatile writes as well, not only after them.
- Invalidate the cached threshold on a failed write, so later reads do not
  return an unwritten value.
- Propagate errors from clearing alarm flags and keep the chip and
  temperature attribute namespaces separate.
- Drop the inaccurate temp_store() locking claim from the patch 3 commit
  message.

Changes in v3:
- Move the alarm, I2C error and EEPROM write fixes into separate patches
  before the conversion.
- Select REGMAP in Kconfig, clear only the changed alarm bits and check
  the match data in the conversion.
- Add Krzysztof's Acked-by to the binding patch.

Changes in v2:
- Convert the driver to regmap and standard hwmon chip attributes.
- Add devicetree support in a separate patch.

---
Miao Tianzhong (6):
      dt-bindings: hwmon: add DS1621 family to trivial-devices
      hwmon: (ds1621) fix alarm flag handling
      hwmon: (ds1621) check I2C access errors
      hwmon: (ds1621) wait for nonvolatile writes
      hwmon: (ds1621) convert to hwmon info API and regmap
      hwmon: (ds1621) add device tree support

 .../devicetree/bindings/trivial-devices.yaml       |   8 +
 Documentation/hwmon/ds1621.rst                     |   7 +-
 drivers/hwmon/Kconfig                              |   1 +
 drivers/hwmon/ds1621.c                             | 581 ++++++++++++++-------
 4 files changed, 413 insertions(+), 184 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261215-ds1621-v1-151cd61d0e44

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>



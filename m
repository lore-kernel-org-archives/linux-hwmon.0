Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746725;
	b=AT5L0TvR2GErNn2llEm0HlghIUsbpsHSP/W1QpSedU6/qfoSKXwWDpVLz7kVRJb/Fctk
	 YlblitVxwJN6HGowg8EU5fnkizSeFVeEmih5Td3mN4hO/SNEfu39R4eASvevmJtkIN+jz
	 H2I3JIFkOkISHUWq22B1CjVG59H8eQuS8kwnKRQVfRZt1NhsssNq7+Q9hQWdBqmob4kIh
	 AdwqBhsoN/B7bCBhZt5+MXS9SymW8r0piAUesZqirlhabtUguPhO2heHSbh+srScortIf
	 CXzMWiHbQj9jVTNxsAHKjtQSZlAFIx4/XhQn6+ONpBc/I5yv4K580WPBhkYwduBXKnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746725;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hD88PWZJOo/ZXhn/z7T5XeyKoiMs5Tas6+TJwc1XY0o=;
	b=grGiSCnjQOAtsifgG8jqiKmNdmr4Gh/rx/MZLCzcged1LmLlIlHPjr6H+EYmIzq2mTwF
	 lqlXVnWFc99yLH/dR56FRl1nZm+KIsHVC0ge2CpHE7XWRwJKttFnbsju9tt6wmkHwLNPF
	 jfV/nCicDalDTx7hgnhIxbXJYYl3uQ4eDGjIvL62EyFiX4o8YQNt8JbWjR2DnOPfV4hYj
	 TGgURx5C/NFXZdAnDgfhT89ctxvIkFA8LwhWtQZwBPUdjee82AC+Jgrsq8qpvZt9A8etz
	 WjTX47Gi/skc5QBFFuyBG+oCiSpUsEqeB/IJ1eLVcq63vvnVa7dwBDPy+gxZHXo/M9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UM7vXP0F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20772606A31A;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UM7vXP0F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797746724;
	b=h1cJLEugpkIj1+pcEaj+j28rvhWzZr/NLVc+funDOMX+PNu72qaAh6J2Ri7v7DTB4Nes
	 V28KXgmMqQCnxwtKRg4UaEiyRRvjTdug6MBX6qGqkhqC0FidVHqEweHjGzBNEjxmofbP2
	 vRhlmv4v6QCJs/UQT3Ag8Dzk7w/wSSPkMSPAboRoF5VbMPQzl7aVScSZ5CFdhLAVQXcJm
	 0YG0eDwcVf2YBQ3A+h6jHXH/BDPLFReKxc7dn0KC1Jsu1LaY3ItksYpvud5HwZpt9aUQS
	 TKcQ5wLhu6ACnSmTSafPH7rvWSuJaLQrluUMKkD35/UAFKIF/8+qwM8Eh4mP0mTVzRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797746724;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hD88PWZJOo/ZXhn/z7T5XeyKoiMs5Tas6+TJwc1XY0o=;
	b=M1am4cjplsUfvgqGO7FwUN32k2pT2SA8feVRzGNjbONqIOOiK0k2ZhAGXKIo9iS9ytxL
	 J8dQg6lOoYxg+v789YKX2RJBRB80ZCvYwY0f6Z29fpZGZEMZbd9gwseLGSMG3jpc9x+Dp
	 6cus4WDF2ULoBqK37yTHvkARHgoygL35txXZoPwdkS3cjGyahq343E5lJ0J7kbV3Z/Kl0
	 VP+vRrfC0L8VK3p6ewP2jLeEGYINsp8VhY3l8RYjVWYg8smfN5rIbLF5F7IdxYLrxLnxX
	 Ou3FqOU3htJm16EvedSBeLo2QLZW1ZTGavbXpM2M1D/xHY8lhkC1XIXDUX0vaP5MAEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F8E21F000D9;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746724;
	bh=hD88PWZJOo/ZXhn/z7T5XeyKoiMs5Tas6+TJwc1XY0o=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UM7vXP0FvXEr+eL2TePCyMJCFk61oVEr2yifvVNtiOzZeMBF0EWXaRJXoN6tlV7b1
	 qln1b9FgxPcvT5Eq7a39VW30gaGgqc6S3BWpj0Bx6MGziCOFcKTsIXBkmh5bOB+26f
	 6sK0woO7TnzkQWTJoGOmLQuJ/TFZfosfgVk6rscgvO3lWk4FBKMaPgYGaaHeH7gqWt
	 NSbyiJrre04OGsInZhoXyfCIAvjTLiV2vgqh7jwq8LoaXiJQ4CqvrFVpHZ4YGFVJ3w
	 xbYbfGO+tvbcn1Xyn/iefFsQZd4Uzen6xTHr0sosyylqe0276ExooJk9JrFQ2JNxIZ
	 Mw3S3mnB6S18g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65ADC55B31;
	Sun, 20 Dec 2026 06:05:23 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v5 0/6] hwmon: (ds1621) convert to hwmon info API and add
 DT support
Date: Sun, 20 Dec 2026 14:05:27 +0800
Message-Id: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23OQQrCMBAF0KtI1kY602TauvIe4qJNJhpBq40WR
 Xp3EwVJQcjmw39/8hKBB89BrBcvMfDog+/PMejlQphDe96z9DZmgQUSIGhpAxCCHEGCBmMJbMF
 Kidi/DOz847O13X1zuHdHNrc0kBoHH2798PwcGyH1/u3GV0hmx6iw1a6rN9fryvQnkUZHzBnlD
 CMDC21DxnVlgzNW5qzKWRmZ0+So1hYrp2ZM5azJmUqfrDXXRdkQOftj0zS9AWt+4J9WAQAA
X-Change-ID: 20261215-ds1621-v1-151cd61d0e44
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797746730; l=2487;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=5tthGASZc8EppN4Iv+pm2TjsMz8kJnSUEE1d0ri3vwg=;
 b=2MGnVD1NS05wb82hdkZ6Wb3YLZOqc0hPxz7L5Ff/bGsRlMAZS39k6yenrdtX3cIBIOdWw/Nku
 absbkM6NrfSALdPKnSWUG/y71aY78iTpkf9y1KtwzajBIZ6WjmgMOWd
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

Changes in v5:
- Keep the reported alarm when the NVB wait after clearing it fails: the
  flag is already cleared in hardware, so returning an error would make
  the next read report 0 and lose the transient alarm. The NVB wait before
  the write is still checked.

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
 drivers/hwmon/ds1621.c                             | 586 ++++++++++++++-------
 4 files changed, 418 insertions(+), 184 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261215-ds1621-v1-151cd61d0e44

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>



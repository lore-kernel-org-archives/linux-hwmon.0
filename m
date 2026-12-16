Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408065;
	b=ZMAzPdtZddlUpfWqArwsu60phs5qRBUlcdK2Mvmukio9Wok9dKfhfA5AE4MynF4z4ZKT
	 yHkFsE6d/VKSu9/aC0q80v3Udz6w2BVhwSX1prU8CiLVGFb6rOzsPSb1hNzQOkZrkrP9+
	 q6hi85s1Rt6g446ZIM4wgMkM9OKlmj9SNobIwj3DeuQQtW8GB5up0/30buCeAOfh4mgIs
	 kASlaXMTbx+vPQOmyqB8V2xPprNUDja0lQ5CLx4YytrBZIDBxbCQHcZK+MUB2ryr0/EJq
	 AmlCZt/FL1P9b/K4ze3LWX89GZ9IT9Cz/HKqxQyREBp2ywOeD15otYrtf6Y357PwQXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408065;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=omQc1T3PFqgHTEP/OuXYwTbs0wxrk+rJ8HBHjJNWfE0=;
	b=lEysXVlxvIJRv/4L/icHigyMzEHNFXHckEj2EphlIc58KfRbRcUz/M1c55gpdw5mN0LT
	 esUCwN7Rj11knxZmNOeRPHITxNg2iyPAV+P5+p9M+GtW6UAKu8JKoof2kUgV0qm65II/R
	 KBPR2i95kGgc/M/E5l0zoFsaHaSXwpq/xChgd6JVKn8Vm4BQW2MKbeKtUFIw8kQg5iV3S
	 wTRoW7hrNkpNE/8Z8fCYVVFeE+Ung7AnliC0gBBA1/HlsqXdydaZ+8nWJ/dIroVpZsaLH
	 KqOsTHpqOmkswinhANujGU/muyQQcVdl1M7/FvTyPhHBkjcZV8JB8dd9Lnjy6GJrHSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxQqZQHY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359C4606A31D;
	Wed, 16 Dec 2026 08:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxQqZQHY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797408065;
	b=2CDp+gIFiE5EHta6uPdda0ScP7asUKl51/kivyeVv61rbWKtSqHHF7UatT4UR7oaU7Tj
	 UhHq3bjtaUjlK4BnJeZ5BrPk01nx1MahhcpKTJdJNxjIB5eCbiU3ia9wqKTLuIhTiQolK
	 SiZadx9npWFzPLVuzey07iWxBH8z/o6tg2oAy9OqX8mK258Nmqgr4zQ4UGWiqmN9WiWe4
	 jbK63LFNhiyZNf/AByOuRenHJktciUi8LpmX9DA2cKX4X9nyo9O13v2pY2L2H+sLAYzoO
	 utWVfW7MWqsyGpbbR7nA9dCFjfBny7esPR669SLudjH5NGAwmdTP+DQC1rpqsRDahtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797408065;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=omQc1T3PFqgHTEP/OuXYwTbs0wxrk+rJ8HBHjJNWfE0=;
	b=Pgb3nZlSbh5yOKxQlKyZ73Z1VRHNQsydYyhcC5mxduHkth5IxIQDCQ513PjTLMQyrUbH
	 5AGJw24PNqmMIU4KLmKAeWVJZz+D1Ob8P8Y9Hz8kJ8yIJfHzHPt1FUNSsYRpF16bVlFcY
	 ntI70H4r/xxlrsfQ6dp2S7qt9do75YnXYjpAqSFJD1QGRoZjmTOtuMUb+Xl+CQ7kgIZ3h
	 32jaVyYJ42MfSFp/7XqZ4EQks6X6vX+xwFiPKl5GIYzx1mt/gLPqIO8XosWkh1qosQIqQ
	 xQb4WbjDUrn4Ui5+sPx5SgQS+h8mm+gPL0KunrKM8rtPOGqtvyiN2GVN/l/payWm/pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64D251F00936;
	Wed, 16 Dec 2026 08:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408064;
	bh=omQc1T3PFqgHTEP/OuXYwTbs0wxrk+rJ8HBHjJNWfE0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lxQqZQHY3A73RxvI3J/ohLRsvSkrHmTNhVzj3tbiOcWvuICu/alVcgW1gJDODMFaB
	 YpCTz3VR4SsBM3m4cfxemcar9HM17Vgomjgtars/Tf+8OLovlHf8+j2vdJMTCyZupk
	 C6XKGbaN+26XI+7fuwqO+q4GGC9ZTUl8tuDFOINEVTL4Qury6LrEiGF8P9E7HHfsUG
	 GW8toDXeO8+/LxNYPalhQ0KP2ttqEH+DX5aGv7Zho0aJjE7ceAFRpOMy5d6tYiXGgA
	 Cu7bf6AZjHWaq9XrF32mT8BkxUmxqLjj6jqUMeJzx3vh4LPbdTNMgtRvdlsVjFDJSY
	 39nFxo20AOb7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBF3C54565;
	Wed, 16 Dec 2026 08:01:03 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v2 0/3] hwmon: (ds1621) convert to hwmon info API and add
 DT support
Date: Wed, 16 Dec 2026 16:00:59 +0800
Message-Id: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQrCMBBFr1JmbSQzNEVceQ/pok2mNoKNzdSil
 NzdpG6Fv3nweH8D4ehZ4FxtEHn14sOUgQ4V2LGbbqy8ywykqUFCo5xgQ6hWVGjQugad5rqG7D8
 jD/69t67tj+XV39kuJVCM0csS4mc/W7F4/7p5WjEPTDV1ZuhPl3k+2vCANqX0BWRC9SSxAAAA
X-Change-ID: 20261215-ds1621-v1-151cd61d0e44
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797408062; l=1473;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=YE30Bl1kMu9DKKvgG1kfqDv+nWEfmMfvB4tWJdb6ZPk=;
 b=YCVGtOJg/omrGFfaybPwG3EiZwhkSSNAPsua5s8hlpTX6kKKCmYfMGgq2vbJJdbvBthfzv9Pz
 zKMOWQZmquSBnOnxm4dvxzsJ3YsqH0vPsJGav2UA/TEynrqehUGUpje
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

The DS1621 is a digital thermometer and thermostat with a thermal alarm
output and nonvolatile TH/TL thresholds; the DS1625, DS1631, DS1721 and
DS1731 are compatible variants.

The driver now uses the hwmon info API and regmap, exposes alarms and
update_interval as standard hwmon chip attributes, and can be instantiated
from devicetree. The conversion also fixes alarm reporting, I2C error
handling and EEPROM write timing.

I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a DS1621
on i2c3, including the thermostat output on a GPIO input.

Changes in v2:
- Register access uses regmap; the local cache and private mutex are
  gone, and alarms/update_interval are standard hwmon chip attributes.
- Alarm reporting, I2C error handling and EEPROM write timing are fixed.
- Devicetree support is in a separate patch.

---
Miao Tianzhong (3):
      dt-bindings: hwmon: add DS1621 family to trivial-devices
      hwmon: (ds1621) convert to hwmon info API and regmap
      hwmon: (ds1621) add device tree support

 .../devicetree/bindings/trivial-devices.yaml       |   8 +
 Documentation/hwmon/ds1621.rst                     |   7 +-
 drivers/hwmon/ds1621.c                             | 551 ++++++++++++++-------
 3 files changed, 381 insertions(+), 185 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261215-ds1621-v1-151cd61d0e44

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520276;
	b=ebrWhL+TBeSAl7rJgzX+KIsYWsacyXOOoPBQWr24frNOBpX8QhyB2A7waW/VKt6RVaHX
	 UA8MAYvrk4DCXRU39J4TiszUEa5/UlCSnAllO8cNNLIGyHksxAi8elEecujmx7OYWyt01
	 ZLVrWpUWTOVjeMxqukXQu47pNAVwSdDlzKfUP9v175MwMDXvt/Hz9JQH7Oi6tvxqyXrAD
	 vvVlwC7pgzSZ+20FaggUnUdApm1vgKOsF8DR+gvZrModNY4S2fVKo5n7AOT1wU4fLFCIw
	 vkNOKkoqinf7I3UE5O6BqE6L6joH7NYF5M5RP+E+2co3E4IuMe/zJphZD0Wn8eyNwEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520276;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=z7bnlmRMQt3gSne7ovM2+H1KV5VQb85TT+wqJbhjjp0=;
	b=45vhD5utBxB2tT8qhOatyS5k5JkJlGa/ZvnWigFdxvZemEGEmAluz8C5NL9QJUY5MJUX
	 gE4tWrUqihFRL8jQITxTXfGhR2JbW7ej9YgOCiQJo8zq3TzlosFdS/WfoHTPnvLACymLu
	 ndTsCRPgR+c2hHwHhheg1BgJ/2wTMNRqTMIYb4YLmVFQfmnIiZ91blPcdetTp+Axnij8Y
	 Mktt/bs3Yg4JYXCz8kUtW7aCiNjemtwGWTgrZnZojckNGcdw7XIo/xb8sYDgTGIkYeYCB
	 q5wMp6PHE+YE4MZDm7rNnWc6jy/Xgb4J7IzHpNvDZ60kkL0fnSEzHNSdx6qM0bRcKmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ77O1H1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6028C606A31D;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ77O1H1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797520276;
	b=kKteQzmBgAPl1J3ZiSxDWHAoqSrJ1WDTYgyEF8+36bWJvilpVraVDlrpyDyZ+3GMU+lq
	 khNCt1PFLhW/oX/JCcIgNhed/g31lVeQQCBiDVShtoxS5Rt6Vsv6Hrk3pk9tbMJA3Pf/J
	 0SJa3CDBVvL69CmRoqYj/wRwpE6k16YUsNZv80i/5a85CLQ/pQjxJHKHmD7o4fe28g7IZ
	 c3Y93CW9wVtXpobLN40/I/MaJS7mXlPPWWWTdUJ+Kk8I6Fz/ODVjK4tk3xmNjpNxgzVbm
	 xCSVZjyFl0a2g81Tx9otTMR2RJwbDxmoAKs1yeocmx4GyzCSoxHBIJtUJhbSdSsTCFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520276;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=z7bnlmRMQt3gSne7ovM2+H1KV5VQb85TT+wqJbhjjp0=;
	b=c7XW85Sfqk8e1y0bfoab3XhQ7vf9gd+1w4aoKAhLwOfhZHUnr8DIr3JhibvMeTBX5tNr
	 tfW2G7qExQmzgaZXwI9RWfIVAjreY7TCSnJeXUGjoEC/jrPaP+nzI5ydANdhApQ8tUen2
	 BAIFUdwPCqnWOBPlIql3op7r1koj8Iwic6gXUyhO/O5FpMUlCf7hciajWplkl2OJtmpCX
	 MBaWfVsPCAQseXssSKYyZsYTPb+b/V4kSN4opHlMPaS1WQ0rDizatyUkq7MjqR1bNqTOG
	 mJREOEKdOY9UuYYggdAabZP5OBuP6iP6OOOITLxrP66Ezyg2YgMADRJ3qjwOrNP5XGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D4D11F000D5;
	Thu, 17 Dec 2026 15:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520275;
	bh=z7bnlmRMQt3gSne7ovM2+H1KV5VQb85TT+wqJbhjjp0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aJ77O1H1i4dw8EObaXlbZpzChBbW7f3it4JjRy8dqX0oQFsUECsamxIrayr5VF1LU
	 s6qK9ZObs5JTihFDk7WwIliTWkUS8cgYtmZNggQAetMdtPaKe/qowqxAw4T/lFhj6d
	 9afojV63JaEJXAPmO/9N8VGjh0ciLC4VoNRRlAI9kGNnzBd/Rvk1nbgnuAUPq4wF9Y
	 qj7rBhbdaJyGIiZZL+P5ManHCUGhWeJRtv9u7ITFMN5zJOaIBCchFmm28pfkYNTUQo
	 V41VUeCvrqdEfFnzUDgqTrOrjinB/1CZPPkYWtgqyO7Z7GJcbdOpwPmsW3zm9yZd0z
	 eMxcH/DAHvpnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C14C054D69;
	Thu, 17 Dec 2026 15:11:14 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v3 0/6] hwmon: (ds1621) convert to hwmon info API and add
 DT support
Date: Thu, 17 Dec 2026 23:11:10 +0800
Message-Id: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbQ0zQCOuvIdxAe1UaiJIi42Gc
 HdbTAwLk9m85L83M3h2lj0csxkcB+vt0EcodhmorumvLKyODJSTRMJKaI+SUAQUWKHSEnXOZQl
 x/3Bs7GttnS9f9s/2xmpKgbTorJ8G916fBUy7f914uWA2TCU1lWkPp3Hcq+EOKRpoq8mtRlFDj
 U0tlWmLmn7asiwf6jycKOgAAAA=
X-Change-ID: 20261215-ds1621-v1-151cd61d0e44
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797520272; l=1819;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=APIWmHJIC0muewvQ4uvvvPsJUOdWO3M1911wlfNVmHw=;
 b=xkAMO3PQRBVISZQu592swxELDemoJ6P8mZaZYgsTXveoTTZO9HN0e6Gg5r7HKKG6O06thTFux
 VoXEo53seEoAg9xYtVozWjCT83eo7Ee0HjGkIjmrywlv3RS6kGsiEh1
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
 drivers/hwmon/ds1621.c                             | 557 ++++++++++++++-------
 4 files changed, 387 insertions(+), 186 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261215-ds1621-v1-151cd61d0e44

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>



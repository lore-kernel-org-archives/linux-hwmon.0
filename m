Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905565;
	b=DBYrR7iYQKeylI6k2jTSL9XJDUaTfLSrPbyoDCcwEmm49J5Yy7HY5xM7rdjFYJzpCXF+
	 akI1xGFoHxE86rkJbOIBgeKSYxyff9PoZLPBEsnH2Jk2TQR6ldvC0hcPVZ4Vc1wHSBj2y
	 jXQFDkILWPnm2isYMzEaZctnpUqRs+oHCPIC7bwsqvYXytFnvHGJA2vjYU6rmnwRVRX7v
	 dQrVdtAu0pJfho0pZXRmFjtBMheIQcX4auYmFWpdswcy5HLgC/vLKDurj/jueyvFsIkYU
	 VFnyWrj3eWZEcDg0XMd9TfVTZHEWErYSFgkQCKV/onNjrDm7kV2xs6Y+y3jtXN4BQlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905565;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xG0JxWmtYzuSjdKcTV2aQR7cFnqK89WjwHceZRqS/M4=;
	b=IVOGaqoFn/B7LgTQ4p1e9Q0Q1h2znD+oz2XW/lnjCoz3TtRlo6V400xctPMe1uGDITO6
	 RN45RBc0+bl05fEeFWvomDQHrwruGQeONlrLtdQ0LnGeuYfUk/Vx16AM//RzEg8UXwFF5
	 2gzIrGCGkwmnuYjlsDarLdxerw85haqz5uYuHhZuFuUb9OaJt1JTmWYs4fzDsq0PN1Vr8
	 jucsCxy+MzBl64aRSoyd7KPw02YGMgxxB29saIh/O8qyUM+iW5dHSfwuojSA2qwnwOZdx
	 uX9Nymy5m23JobPAVhT4+R4GIq1dl1BToPhicUsCY8bWN6V8Xf1bOm0qW+vXn1n1XJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk1Wdq3j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD0C606A685;
	Thu, 10 Dec 2026 12:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk1Wdq3j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796905564;
	b=bTQD/y3gZu2LBs5/gj92ZEhX02Fj/74nyhFFr68wQb+J/Knfn9Lf5PSUkf1jtT+ANuQK
	 pBSAdvmRkDFinZQE4DXYTZ8p1gXs2oC9dsQqB3qRexHMF3WxVB0SBt5IqnFvgYzzo/I0l
	 BBqOufAr/UJe3+m8eUtoY4yTx1xygMpryDNsOoRlrjLzEbU606XjZankua9DiYOrBHv/E
	 sbu86GaxI2LSGqgewhhxYJZD2ggbQRljHiHDOf2W3E4XEqUvOpSDOQm6u79/TkoH8a23C
	 ybbAFC4RmgLlQmedYzIW5pMoYBUKbPBB+1BuIxyQXZbdNR6opn5r+sozZL+9wKTpc2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905564;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xG0JxWmtYzuSjdKcTV2aQR7cFnqK89WjwHceZRqS/M4=;
	b=rxQu/xXucGuk7iVScvJsn7azkDrJytAgZSFpjuDg6d92XJn1+Mq3V70yoWKGDoqkwcSp
	 hiXuvdmj42bj5d0AdN37xKN19K+jmSwhfFg+aFxq3oKXq9/wQFGD8MW41szaMI8DE1Iw6
	 IS3PIzJvbptLLNtesxvuqn/bmE9jebah9TrMmeY+Vurx6neG3JAj5Ced9+jnFCdYMn3TZ
	 Lb3mnDB+MHkQQcU/qsmJdCu+qwDOkB+Oe8wXdQnF1EU64bvm6BIGMJ7tYfK3kFU1SP3Z8
	 sG/zuWStrL7usSxyN0qO25trvzUwqrLo1WBBXtsLb3Zlv5VAsatZzowjHRjYgThV5Cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C8701F00A04;
	Thu, 10 Dec 2026 12:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905564;
	bh=xG0JxWmtYzuSjdKcTV2aQR7cFnqK89WjwHceZRqS/M4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Lk1Wdq3jc7f2TZbVnEGEOvHNMIaEMP/uG+352GHcfFoFbxZBUZXDMGHBY1ObHY3JW
	 XZ+faCJvVaxtVoXPHufwhr/PzT8lhILT/y593b8JsTlFfCiFCjL3ltlr7qQ7t2FIBR
	 4kckw4QekF/Lq0+yGPeTXs6mABk+vncq5OsWIg490WvdjI4Jp5+xSfrcw/lh0V3aXo
	 pHYcoCZppuMBSRtv/EcA9XEcZA8+bBbtVwtZUWD1vORSpo4zO3k3dRTXH1Ouq8+vWx
	 /1YEgwL0cDmpMuBB6evkTwQBk5I6KeU4TRuTCgeA5MFo0iefiUxMyUkDbIJu795xe2
	 42Ix2GsjZJwvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B450E52022;
	Thu, 10 Dec 2026 12:26:03 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH 0/2] hwmon: (pcf8591) convert to hwmon info API and add DT
 support
Date: Thu, 10 Dec 2026 20:24:20 +0800
Message-Id: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQ6DMAxA0asgr2sJm6HDVSoWIZjiSg0oKYOEu
 DsBlm/x/wpBvEqAV7KCl0mD9i6CbgnYzriPoDbRwCmXxJRiN/96h4NtH8WTcCK8WzGci8lKbiB
 mg5dWl3P5ri6Hsf6K/R8f2LYddsW3m3QAAAA=
X-Change-ID: 20261210-hwmon-pcf8591-v1-7cea24ea362d
To: Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>, 
 linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905610; l=1649;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=M+S5U/RaMl5Dcm30hkK3VlJu2fh5D0bJT1SbtgQ45Wo=;
 b=TMUmJtrgGnHZhEDCAPpl3wzAzUsdcTeAbc/6AzoRPwZogmbe6lJg7PWo/M36HLEw1oU9CZ5BN
 BhzWbdKCkRVBtqoUm/u5UD2BxdakPfcpcoeQJ7kfkTp9lcY8bZotDtP
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

Hi Guenter,

this is a conversion of the pcf8591 driver to the current hwmon API, plus
a devicetree binding for the chip.

The driver still uses hwmon_device_register() and creates its attributes
by hand on the i2c client, so in*_input does not end up under
/sys/class/hwmon. Patch 1 moves it to
devm_hwmon_device_register_with_info(), so the hwmon core creates the
attributes. The input_mode parameter is still supported and decides
which channels are visible, and out0_enable/out0_output stay as an extra
attribute group. While I was there I also stopped ignoring the errors
from the initial control byte write, so a chip that does not answer now
fails the probe instead of being registered anyway.

Patch 2 adds the binding.

I tested this on an Orange Pi Zero 2 (Allwinner H616) with a PCF8591 on
i2c3: the driver probes, all four inputs read correctly, a 1 Hz triangle
wave on AIN0 is sampled with a 1.00 s period, and the DAC output works.

This is my first series for hwmon, so I would be glad to get any feedback
on the approach. I'm happy to rework anything that does not follow the
usual conventions. :)

---
Miao Tianzhong (2):
      hwmon: (pcf8591) convert to hwmon_device_register_with_info()
      dt-bindings: hwmon: add NXP PCF8591

 .../devicetree/bindings/hwmon/nxp,pcf8591.yaml     |  39 +++
 drivers/hwmon/pcf8591.c                            | 335 +++++++++++----------
 2 files changed, 221 insertions(+), 153 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261210-hwmon-pcf8591-v1-7cea24ea362d

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>



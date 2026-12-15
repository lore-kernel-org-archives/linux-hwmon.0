Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797312693;
	b=TMUqgKKoAmRmu+x9xg0hw3DNkxAXtDeZXrUdYmYPYHqgxhOySCI8iZAO5MznrGga/64c
	 KH01YDPKlQx2nYeTsx8FpS6rnam189MxE7pA+H+1mNAIYaQIVyzO46UJX27nQaNRfkyp3
	 DcIQNFoGm6d6r+Sh0UHUyjs0oOw8u9mvh1xlzr/i4p7CL1wlNZrPQ5RgRkBCHP+SZVUZq
	 /DXI8L/S92FxVYRfe360qrjLjmyI+w5QMyI6VZv2ZUjfQSZuseMI0DLQMc2l5UuPqE4gY
	 QTEGtGjHejR+sFdww4NZlIt1WSxm5q3jUvaIfsewtSb3wVaKVNMISNkj+2R8vbdc8jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312693;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/uA0PQ45QhtU05Mm8hWh7xjhi/J2HND1Cluo96My6OA=;
	b=pPo3MahK2gIkpdDpOWIbRM/Sd9S7q0YZ3liyvJi8Tnl36Q1wDuP5YdfgJ2dlVjPz0pKS
	 7b9M5+grQXnZJwen2kijDuvnEHp6jK8x+lcXkVsVS2YmQWbJfqqozuzzNLFYFHKy8cG5k
	 nkjuwJkyuqDpahie83yQ6WG23Jx6GzBP1ZSnhNUiZU16NnYpe61LF/4H5sQfhGTzWqtb7
	 UZ0vHWelsuHVeUaGrELx8uFgFvpw+MoqmUepaOnsEm3kgnzFmlf40J9lAVvt1c+u9F/Xq
	 9AFhGUD2MAG8sLcl962Nz/g3xmCGrglcWsWfvhnJnjAXoLOWzk9hIGxU8SDNdHO8FMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6hI342p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC041606A31D;
	Tue, 15 Dec 2026 05:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6hI342p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797312692;
	b=bn8wSIlhYaaNIakQNzoCZHf6l6BlO5EkIYKdvYtUa1fUqaBClp8LeGNeKyHhUSrShyMq
	 wSePz2Y6+V/jmGEtmKVjxWm1WTDDz5q0eaKQXW18cqOYJZG4UvUIKarqaGmbj12lWY10/
	 bJsVEWidlgoO3Ijlz5UEF9i2pDNEp2mxfJh5X3ctcqjREtKCqZCDrEtNk/IGRVs+STHnL
	 kVATf940k8fYweXr49SmNrh5JxfCI+S48PqxxmKGLrOSxNx5vaFuBwSoMSZZ+RCLj25Ji
	 pLnHmd4DQBJNTZmvzFY4hPvY2Vj7hZoFzQCyh2tGkehXT9DwvW5afYYZnxVLXnmC9Bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797312692;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/uA0PQ45QhtU05Mm8hWh7xjhi/J2HND1Cluo96My6OA=;
	b=sh5ua0WUejX3jwud3YhhdCXBLZQGz8ubd2tBsqa/s3wQLLhL6ztRTFXsSIiLjq8blLSn
	 vTpt7mQPL5cSdfd+dPD8AO53CM8n00psWawmKTqRa5TnlEMeWgZRIKvMPz2koTLBotMOh
	 +D7zAAxNbjLTofdYWl2CEvCnrRrOej2b6dwmcptsgE+KBkIg3j4rNTw/AYxbAWYliDzjd
	 D8rrZQzoO4JVYjE8YOxES+aW8uhV2tlQ0EOKtNeAKWgf9uzHJABpM3Gcv8tWv85tFCNjf
	 gzmz7hsylpVWVknXXspuKejP6mwZ/3t6uCVoe+kx1lN51pqueIK1b6uhp3gWhd1fNWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16DEA1F00936;
	Tue, 15 Dec 2026 05:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312692;
	bh=/uA0PQ45QhtU05Mm8hWh7xjhi/J2HND1Cluo96My6OA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=J6hI342pmusPSNiXKXzfU/PKOfNswQGgl8FGr6haJCK2DDvSAcblJAVF1MxGTja5b
	 gnPW/nSpVYq637osiihQwnsFRfMkB/rC3PyGDwM8PXU2VTf7SZtZ7KzsRIAH13pow1
	 zFJZvftYGK9J6qHmPM5v6n7+P9+kDhRDn72huMxFsnXEFlzoiitRRDh2eg53Ph4k8S
	 mtGWX2z5mHkFRBOzvI2vJDgZLx6tk6f6P2zcLKUeCdFC8Yav776TBAckMgoyYAiCGN
	 5kazN6IuDlrh4XI4wX2nmjvQKeUWVLT7X6fSoEA6IGBynZzNeAMHQn68iLie7B8dYD
	 rIt6WtHhR+Teg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C71253FB5;
	Tue, 15 Dec 2026 05:31:31 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH 0/2] hwmon: (ds1621) convert to hwmon info API and add DT
 support
Date: Tue, 15 Dec 2026 13:31:27 +0800
Message-Id: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBvIH0wWXqW4aJNpHRdaMjYIw
 bsb2+UHj1dJOQsrDV2lzEVU1qUBt47i9FjebCQ1k7MuwMGbpAgOpsDAI6aAZLnvqfWfzC/Zf6/
 7+Ld+nzPH7RrQcZyUj9v+bQAAAA==
X-Change-ID: 20261215-ds1621-v1-151cd61d0e44
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797312689; l=1785;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=/YHiz7YHpmAoU1tZf0FfkdD6zPdPkaRMSs6PmCkphxw=;
 b=WxVRgBY3XrGt2it7j49Bi436X+wdzMjOixH9Mnd2V0yYjEKnasQbw6Z4rNpIRQjBiJzKvu3aB
 wVNB/bvuuTVCMwUWhUAz3ow/QeQVjiWDehRxgiyiGVWw6D+sAAgTyCM
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

The ds1621 driver still registers with the old hwmon API and creates its
attributes by hand. I converted it to
devm_hwmon_device_register_with_info(), so the hwmon core now creates the
temperature attributes. The custom alarms and update_interval attributes
are still exposed through an extra attribute group; update_interval
remains hidden on the DS1621 and DS1625.

The driver had no devicetree support, so I added an of_match_table for the
DS1621, DS1625, DS1631, DS1721 and DS1731, and the compatible strings that
were missing from trivial-devices.yaml (DS1631 is already there). The
hwmon name is now derived from the chip type, which gives DT users the
same name as the other instantiation methods.

While working on this I also fixed a few smaller things. Alarm bits were
still reported after being cleared in the configuration register, and
I2C errors during probe and in the read/write paths were ignored. Writing
TH and TL in quick succession could also lose the second value while the
chip was still busy with the EEPROM write; the driver now waits for that
write cycle to finish.

I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a DS1621
on i2c3, and checked the thermostat output by wiring TOUT to a GPIO input.

---
Miao Tianzhong (2):
      dt-bindings: hwmon: add DS1621 family to trivial-devices
      hwmon: (ds1621) convert to hwmon info API and add DT support

 .../devicetree/bindings/trivial-devices.yaml       |   8 +
 drivers/hwmon/ds1621.c                             | 259 +++++++++++++++------
 2 files changed, 199 insertions(+), 68 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261215-ds1621-v1-151cd61d0e44

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>



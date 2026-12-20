Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746725;
	b=4vEANX4aRA0XZCH1WaMzZRshzL3uXiXfMhWu4JgMi5QRjepr2THbiFCzEhVXsUJ4s0Gd
	 5BOyXDaiIf1hyR7xSVIUucqD++iyobJ/Tr2OxK2QwEJ3cVT2UFsW6CWhwB2iS7GsUq5OW
	 3Ap4ssS46ZqDgNz0ShQU3HQsLhlu4dBIM623l5iAebHTNkB/TfYJyoAZPkTe3h8djScDS
	 gHH+2luiLcp46u47r5SptBROACxgYcWTkr1RZB5iG+EKlWvqOKUUxEs0n5cE3O64k5ji4
	 PRv6ihFwBeh+Uz9Z81mJU+n+3l3pBwuWED/davNwUQUQjQyWy+UVesODh0nD4iqdkmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746725;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	b=Rnr8Z2GBZNEzcU6yOC6zsvsrabZQl1pbk0nuvfSfVXukJ4CM9ZFXbwdcNd+qDZp7zlkY
	 89Gu7rn9rRLok9Ngw6XOxGpAeSvVUqLtX2p21ILFnphgB1kRX0Q0gZa0Q3/xcSjrQ4a1x
	 NqTZGuYKdIHQjgepzKoJIABJ7lQfcMMBFUGDMqge7DiMizBR82dDihT70SjBitaf8fz3u
	 vrefhfiA+Lcc7pmoqUqg2RpRZEiW+r5xpOmZ2fVEFtWiLDW2mUxD6Ti80pnAKpMPaPSot
	 WNXW4IKE5dv0s16AlxyDIhHu25E+Flgvs11sNngUDcXl/cPuEzgopTDTcLfYETLrzKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EENi/rDE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38418606A325;
	Sun, 20 Dec 2026 06:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EENi/rDE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797746724;
	b=GKfQ/PTIRIDLRQvLlX/6ZZn7abs6sbfjoZ51mW/h2PvYxEH4svRcosuKY5ki1Utv4dZL
	 HtyoTlFnXtmrXiVxUbEguny2ptQwXuYAmC2kwIO1kEB5l25nI3dfiHhQZZVsdGHbig2Q0
	 yJvvOwRd810cbHi+0PUFYg76TALVqy59FnWw8XKzuWF4yeqjIaGn6uOaMvfi7LByilnT0
	 rWz7vyULyv+eTOUI5GYrmistwlvYHLNMSWLL0ZrOc+TA7QVlQz+oyrEaAb4izHKYG/5f6
	 g8ivfDHGmyJ3bMj9wtqadxHU8133ApW3mkA6DZAGO37rseYT6B/LO9FYYv4ulnO7gmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797746724;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	b=ntXLNK5HGKugM9gzxMYfBjWUlNUu8B7YDqKHZ/nEi0Lye2q1hsZroDruNah8dA9K4TIe
	 ktENU0HXUVMwINygU3OnaFppYShzxOryCDYdRDcaZyT5gZMy9L9rOyQO0uwTFyVo+alQ6
	 Rfr/Cs3KIin0u0KvKvInV9flzHYGwWEu1CQO6InbPM86SVbGZe8Lzi+41hek+fU8ugPkE
	 vd0kxtY73yHfgNIHJOn6ZivHwO/RxMECWbSIt6WB0ZqbRfl1/x4i5pM4X4xUuTaGAhCB5
	 Zf0y/DyRYdyKwW7DQJi4MIultgwFeLPfVl0Dq9PiAiajL6hdjDLZsSYKJ7nU7y2XEIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 221341F000DA;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746724;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EENi/rDECEt94as4fhpdWdUTtUw6zYEhexc2P5V4F2AZjiOtB2bnjN0TF7qXScyy6
	 I+j2fwf9NA+Yyn6M0eFrRgchMRjEPL1tOXnn4UMoJ8DwcPMgE1SSJm/wzQ0nCDRtfa
	 T0kT9/FcMHm4UQ1fe1/q2rWsKtlUIPDaCTfcPdWYEYTMoEAc5gxhHecIDJasbqAlsz
	 aQHvNSBp4UtBfHpUjyoxq1ikw9QvIeTr09qmFmZuwJhgbW5EAJgVNewlCvNwW8xHv8
	 JLgZnhWAk78VUtjhi1/Nswrczkcbd1aK+RF9yD4CIR7yM9aPYHIhGuLAIhwr1GTAqQ
	 5ZHfj5U1EADgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5D3055B1D;
	Sun, 20 Dec 2026 06:05:23 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 14:05:28 +0800
Subject: [PATCH v5 1/6] dt-bindings: hwmon: add DS1621 family to
 trivial-devices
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
Message-Id: <20261220-ds1621-v1-v5-1-fedbd9ed7771@qq.com>
References: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
In-Reply-To: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797746730; l=1447;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=LXkdeJbjqf0orYd+lQt0D1ffH69TBSjW1BSapgeg1OU=;
 b=6hnhtQW8WeJ9UcVlRD/2k0xlykvbELSNo3Jt24F4j1jNsK5jYfOnA0JHam60YXKjOu1bnXuOZ
 A4Ps+6C+Kf+BfOg01iAZ9GlSWC5l/j5WDdj0kFbW7rruKc8ols8i3Xt
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Add compatible strings for the DS1621, DS1625, DS1721 and DS1731 digital
thermometers and thermostats to trivial-devices.yaml. DS1631 is already
listed there.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 Documentation/devicetree/bindings/trivial-devices.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index a8b2b9deade4..208036761143 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -87,10 +87,18 @@ properties:
           - capella,cm3323
             # Cisco SPI Petra
           - cisco,spi-petra
+            # Digital Thermometer and Thermostat
+          - dallas,ds1621
+            # Digital Thermometer and Thermostat
+          - dallas,ds1625
             # High-Precision Digital Thermometer
           - dallas,ds1631
             # Total-Elapsed-Time Recorder with Alarm
           - dallas,ds1682
+            # Digital Thermometer and Thermostat
+          - dallas,ds1721
+            # Digital Thermometer and Thermostat
+          - dallas,ds1731
             # CPU Peripheral Monitor
           - dallas,ds1780
             # CPU Supervisor with Nonvolatile Memory and Programmable I/O

-- 
2.56.1



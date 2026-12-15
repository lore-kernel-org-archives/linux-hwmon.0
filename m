Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797312693;
	b=XWF9Oqq8TclX4WtNMkVlTIxajaEPJSPcNOVO0NY4sirnBTBbaL4c6Dn1Y5Zu5t1VqEaH
	 SwAqszmfjUzcdLA4qpnJoR0bUp2NdFHJN/nAUFpwJ8l2oba24DoriGOIVgnthHTaBiwDr
	 65YHEfQopl7CmYO5/GylqhC3b9sVk8W9R7T8TBeIrmf4t0p9FfopuxNoHLmnczAQpnb5V
	 JeuwEmXRkyORP+T3HGQp2ctVRPg4TaZda5BQmf0OyflBFI17mHxON0gNQu1kSDRWDtQJc
	 a9k/YrGyBAuKOZbEsB2oFXjSGh6C39oEm+gRjAqsFH8jTf7KbD+2++YcKZnipoCuBHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312693;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=108vSZpFu+hyi9vi1QNP+6FqdAfAynhYXnqWaE2TPks=;
	b=lRXAUY8q8troLBN/CrFxgKB3WVS0IlG/B5d1PPU9yRpseajIJdkgJmYIvJU1cMgyz6PD
	 SCH0mJABSUnzO/YBKNDRuiWVcP0oo7FLNR7aLvFe/aXDZaVkF7s8DUpmXx0Hz0569A5R4
	 BINT2b8JZ6sLD4CHtoGmKslxB0//KIOI6NEGd9Gu4UnCzREp4DXyd/8Q73tCejCIO8wll
	 RRhhZFe9pKx+aOexiCHK3Ai4KdAjpNW+d4QBI1Gs3Ots6WU5MHEz43mOWeZj7lDPvjnxK
	 K6q3gLqeadhpX/W1AKutNbGStokwJRAHNvmHVYBcSOHuXWaYQyfGdHW7ljLcRythGFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsM2MtHm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628BB606A324;
	Tue, 15 Dec 2026 05:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsM2MtHm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797312692;
	b=tG8b4tXV54aGOUSyEAOgw8gFn74UYOdutFpnZm1UnUnhUzaJ3hFFEMEVpC6f5PMj1hbj
	 /Td0S3/a+tm7I0V2YnPYZ97kVBAxKwH/XI7P6baVB5xbQ/MVXKN10WszqJX6gQe+dOdmR
	 vG8Pmv5933QNjTWvLy5uUFAZdtPX2hAdT3Ng+tvWQhEqmVU1Y6UabZgNkxEy2OKUg6sEA
	 hATRJDkZsVYTpkcfT0HHNXhCHvp/8Z35QwCRNGGnVKwr1wtd7gbpGdiLScvQg/ZDbqwzw
	 7vRgFFbty3uj8TOETODfJrlUqpy6uzNFKphbZFwRYePfDEOl7OR7o7K2TrUvsdXGvQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797312692;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=108vSZpFu+hyi9vi1QNP+6FqdAfAynhYXnqWaE2TPks=;
	b=yVOdefXQxMJQ2X4IYXfdCLdsNx8LYQ5JP88uGFFx2wnKOXBlfKaftyJaedAArVEYHuz8
	 0+8vP1YRhmizFfuNLKBIVWI2L+NuIANkUmFWo+c8I4LnGppQ7/6a9SXrxaa8qJzKQzrXy
	 L3L6Q+wy6s1R8cXmybuhWRVAr4xs4woyNp2OBqdF6CuPkRb9cUq47lfncccYHaRgWL6Ad
	 VNLHvChID7o/lU/jiwTGirtuhSxOH8BNXeItMRBJOzAkp1Go9qh5LU9bffAVB4Lpxk8We
	 xLWYd4kmvUvjzSSPfkGupyMiXce/+Z/er5IUelu6GulIthMn0l0MT79Zy7FQDrKw2QA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A9CC1F01565;
	Tue, 15 Dec 2026 05:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312692;
	bh=108vSZpFu+hyi9vi1QNP+6FqdAfAynhYXnqWaE2TPks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PsM2MtHmE/ijUV3E9O5dG5ibBLmH8oAFnQ7IXNp3So9RnM6Y/3hUI0VgPt0ZeumnP
	 xsQpzjIPqFfGMeexRdNfUcn1DMGqDJYVFJjk2Vo50Yv1jQdb2Ty1/p6dK3NjkgO//Q
	 Jw3hTy8FnWrAr5tjm0fKw9MXH8Sjew94/pTp2mM7MU5HlVZMtz2qhsDKKDz4V9qMhC
	 6QaJDWDL5QBEwCygd3Ajaidcgqk891vAj3OD9yJX0fexA89vaOD9VzEJBI/efhZnFE
	 irGqmjjNZTSfSl/OT5uWe0w/fsOtNx4D8R1uR2+8N+eXaN91+jJQWP9J2o9OJQgRj7
	 jjhFHkFCATgUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA9B353FA9;
	Tue, 15 Dec 2026 05:31:31 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Tue, 15 Dec 2026 13:31:28 +0800
Subject: [PATCH 1/2] dt-bindings: hwmon: add DS1621 family to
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
Message-Id: <20261215-ds1621-v1-v1-1-eefe242a5fb8@qq.com>
References: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
In-Reply-To: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797312689; l=1377;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=nj2ofFT8vTnCW0/yJ8D2V2c7B0RXCpMw9VFbuQmdaxw=;
 b=Ai6FQKowjhUYIRyG6IkDJRXV2Ok5hPWBsjUa/P5JQmQsPSona5dFzXxesmDoKxIABAKZZYIdf
 F9NnkGnvDZJCKhjk1ndygT6ZLCIGGgS+kvgqt4H0Tb4mCZx79JIbVBr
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



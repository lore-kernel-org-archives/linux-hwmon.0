Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408066;
	b=b5FRuReuxUfWW1tt8+48XmMnuP6hXS+DSxuCdgf1GRI2/6tdpNtVXm1sRbud7nx1scw6
	 zZ7oU65rpLV2Bl/OicJqcjJedGn/CbwjGr0l8nNIJy/QGMqLfGCNQiW/Wso0iQ7cwRBql
	 wARucR8dvOOkW5KMvhHDC/sl1NyHFV3qTXjg/MOdsQy2Rz/dgF8B6kR0JOV4BBoKS1stn
	 b64zGydyO7ilTgocGLGm0ZJIDeaejFrX300cs/KgGKH9NVKwhz1mzraCODlC8ELYfFngN
	 A9s8LxvxF489yrt3yEQe26pdCBnFrP8Zzb/yytSni/4hVY9Uz2eiQPa8C4nOGM2XMEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408066;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=108vSZpFu+hyi9vi1QNP+6FqdAfAynhYXnqWaE2TPks=;
	b=xmgku5z8Mh3rMVX+iuOi2dN2G3ZJKF4ZPXrD2lsZ1tLn4u73ZS6yC74gMlpyjSkGDEdw
	 xqrvhsgMFlCebqdevZINpiKdy9WOWe4EjhMzLT38CwRlMjFxXlhqkK/+eLydX6X7wa686
	 0BWa4VIa1wA1OAZ0A5f0PKCmLu2UZdGqr18gYHaEXEY94aUmx7MPmyB1fRYwB3PLOu2Sp
	 nLAX997ip/kdxNyO6zSlbq/ntmi71/fzRp8u00t3useHDN6bO4QxAhrZOYV9k9SCHMdvl
	 GEZDbRFRubDp4jhlG0EqNTZ6Ci5dIRaA21LPV/6zH7p1M9pF8NxoG9mqmsW4R82xV6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQagSaFa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1799B606A32C;
	Wed, 16 Dec 2026 08:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQagSaFa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797408065;
	b=XAI7mw2vpH0oyp9r4+9AW7hYVM8miSFTzHZkxL05i63bGXQQjEJE1yPY3oZ+nAZMb0E3
	 PRYXZ+WXDJwcVQGPnhVqCvMr7aQ1nsLA8hsGZIASCMHwxycLv+0hMO9d2s56W9TkYjZPG
	 U/rELr0CRA+sGHafwjQe9M9m2tdNycpfgqQOP3QtBUZkL+pReyQCh7efAB/AIDzpwQssV
	 rst/Rk44pEcyL4IPUV8PUX18faNIs6EDMuolesheQ7vIFKdPtrcAQUwdyWBN4Qwq9XSUe
	 YGFc9hJFJU7OoedpyGwyZqSqa2aYnki4P9UFljOzE+Up3dkqxSloJZNM5uOp0CTklqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797408065;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=108vSZpFu+hyi9vi1QNP+6FqdAfAynhYXnqWaE2TPks=;
	b=n81FlBKGI8itmBhwtTPtRo5XlNy8NB15tvcKERQ177pQw2U7tfyMDwbp2lgvPYtIwoxH
	 cJhPzPUNRn4wdWfvbADBKCIhbJoPrfjJoOYspp0Ssm9Vm+oIe7ZcOogf9kQ4X92kzjJau
	 unJgCOP8dYX09vn0sTMZ0rCTw2TcimsHm5ix9F3F63LKf04O2rrewd/RKgPP7bTxbZa2l
	 J+atiMRbJvkM71/vJIcBZlXe3FQ9/zydSqbYVfKuJhM7mH62+qdAAf9VUxpipPgCpEKQm
	 KCZtmQLahWXuwxwyNQ5pMmys3rXAC+af4g9e0F+/ufxpLYFcbcZKouw24COM1SJ2vnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 724A71F01562;
	Wed, 16 Dec 2026 08:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408065;
	bh=108vSZpFu+hyi9vi1QNP+6FqdAfAynhYXnqWaE2TPks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QQagSaFawPPjyKUsBNXCMP1dR2vMP9wip7LiLusPIEiBtCPaAx65ywqJ4e5Nk46gb
	 GTjAt3HVODJwF0IgyaYGyAtK5Ddj+9jN10WHbdWvCDbacfR1iiV6Udd3AC/Pbu0TaX
	 H+JEqIH72Gs2hJLtwv3kX+rHufW6JNLt6Bq49tGwExkrjOalV6rP9ieLBEH6xsmJux
	 U4ARn7U408kTxWoayJ21ffnI0eO5SD8ebdeFY37J5TrnBvGxBgj7tu305qu+faBp09
	 6qsAfIu2OQaC5xgwPLGHnShxKRUJ4VSMCbXeHRDKQOPLKcZQYKx7Lc7uQEbT4DXII/
	 jFA9/LJ/rjDMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00C3C54564;
	Wed, 16 Dec 2026 08:01:04 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 16:01:00 +0800
Subject: [PATCH v2 1/3] dt-bindings: hwmon: add DS1621 family to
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
Message-Id: <20261216-ds1621-v1-v2-1-1d1a96cfb392@qq.com>
References: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
In-Reply-To: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797408062; l=1377;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=nj2ofFT8vTnCW0/yJ8D2V2c7B0RXCpMw9VFbuQmdaxw=;
 b=65hNCy0HnrSXCQ63ddsLW0v9mmmZ1fcwB2iBvjTpnePCQL9/It6YTqdh4lVCdF5z7nqiD8Jpf
 UJBXlC+SBN0CpYiveVWMofteTYfqskUfKQ1M6zRSQ+UG8nnlZWkV3sh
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



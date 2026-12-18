Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613897;
	b=FFf4GRJ0mjgJTHkn5V1FqrCBh4fcIZCyl/7zd5sDGGnuBOGFuN4/aQNYdnonOJy1FV1K
	 kW3eSV+kP9m363NbxHKPlwFzhIt2qowFXReuuHsg+UgWSGXZ8Hi4jN6RvXuexVRqSPqm6
	 UIE/NlRogLsZlqbUvYLB8ZLIiHYV0OF/adpvCV1w1I28R6p7QXLB1Zd6KpB6sfVUUEJZm
	 HhwwkKCts6wjr5qDA/SVkr46BZR7z7ulPnrbOBYMH2+g2Y/Fx2SGwEwNte+3uODcGa1Le
	 F2Sng1Y+Kf3ebZXNYL0SKjtN1c45aasl9b3cwwvFO+5Q+RXUie4HkyIHz+JoaBX3Vqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	b=bU0s41+8Sv94C1vIFx0LQXEE8cUhvShigqIcEBmmX8V2MONBWUxHcCwcQBujo0iHqbWT
	 O4H9FpATupe+CTrgdT0AzUIhDaJYUXAI73yPXil99u6MC7fJQp7k7M69vL/f7DTHsZ6EC
	 lygvhkQOaB9mwDlrwdkGhkD+xMLPu7cGKLZxuVysWgjqPdsK6alrAHuLFf+YxDdqIjFS0
	 qS8eCEdRc/sLsEYpWhJEBTqYG1Yq2MfZtnCeyM3T6nqxgSwuhLJOPAZi+qBWgZW4L2Q4C
	 /XR+BU3KmqbfoRr6a8mbgsERns5rljDAGCLtG6HVeCO6ee5Cn0H9JZ93kPhMueya32w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewU3iLFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43EB606A334;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewU3iLFh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797613897;
	b=T8dz7fexBLs/eIwp2icd70f9ae+nS7/Av7de0ngbfv/j4DweRNUNxpkt1Tu/rfeF7p25
	 OGNPx5ySozyCTzJL4iGzFjFBrBSkEJ+1Uhawr1H6KZm1FxnnUuVhbyybx4XMi+V6AsO2u
	 uty5NX45HPAqrt9ycMtglXRCVTbZkWB6+Fa88KrUWbvwdNO3g0qjVnupKkcCtKE04z++H
	 cFkYw8OvYC6gWYep9QNQJRjdRHPd22twOku+HZZKOaoib26D0g9VnQxRB+XSjpBHMlsWa
	 Nka6pC0u7HSs33O5z0cIXgO59uPYrzCvjN5HOpjXulyiK9HxyMlE/cUhgvwm2YMB9+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	b=HegbF/tq8e0t1NtE5DUlAKT6gNFr8qWXg5r2VI2qixUZNdn3oD5Thd3tv2IeKocSJzwZ
	 YqRBmaK3mBaoHYMEVJBj1YkKwDpphVhi0VpmawMZTG9q9L96sk7U1daMOOpfLn+PnH713
	 CJOq9Og128ptRM+sWTNz2UQggPeNiVcRwlZ1Cwd9joXlaVgMEQd/MVOxg/SmuPXddqMO5
	 2TSrGwLQ5wsTj36K2IzgYND/WTSuX947EolYjd9lXcZwL0eZJVPZFugbfISc02UuGN1ft
	 dL2jM+MwQHvJIRqOf7pcuZC8MTRaD9LQTN9zVLAVge6dp7tAcX2fgVc7+mky91Wv1Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D6CEA1F000DD;
	Fri, 18 Dec 2026 17:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613897;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ewU3iLFhwTWZCdGSRP9P6IaoW6bDC9XXlRu9IjMSL3kw6uLRMDbQFfY0IeNkHuUYN
	 OkQ5IAwm9OApxUV56OD8m6PJ+k5SjA99wEphzgmTq+VrBSBoKX28Xu8EHp05/K5Tdh
	 a0v8mVzXCjKU75cvU9KAuDQznPD2V2lKLIdNl8kXsAC5p1P6XJiBU6G7nfwJS9r2Hv
	 TpnuFhNV7qE9iW63sPPSPYvCRDmWOlxw9+zRz+W+kuWiNQQXNpff0gmp81bKVnJHpT
	 uyYuIenZMkT1EJln7T5zlNFNW6BAe0Sw60fQ5Fs8/RheBnWg++KEWnCg0ASglV/6jX
	 74Nkofe29ltVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61A46553E5;
	Fri, 18 Dec 2026 17:11:36 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:37 +0800
Subject: [PATCH v4 1/6] dt-bindings: hwmon: add DS1621 family to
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
Message-Id: <20261219-ds1621-v1-v4-1-e85e803966fd@qq.com>
References: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
In-Reply-To: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797613900; l=1447;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=LXkdeJbjqf0orYd+lQt0D1ffH69TBSjW1BSapgeg1OU=;
 b=IiBqXFak4tuUPz8xkP6hgJvXFv977Ro3nAev0rIddOS6hxL0ZUG1TCa9Us8yA9TastDyQHxr6
 7R/KCwB3GZTBgurR2xKUzcAWFc4SHgw715dYe80HcB505LXIwAsp2nP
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



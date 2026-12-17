Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520276;
	b=YrYRcRLqXWUrzXz0AkRhFnsvuhZeMAay96fF98VrLwUdQBg3FGZ5SUB8weNZCoZgyfA1
	 OSHDOl7mRs+jpOfpSPe138Bny31+FYjNZZ63YuHKnh/bWikNqfKuIwGMqHbtonXgUKMiJ
	 G/IzIbmqUb0innHMug3cWVNwAZd8dvsbNlu/QoY26P1KLKFlLt8fUcpyW/1G4zoUm2lwX
	 jzhdATgY1GUqU0vDSAWfnUFbgbxwHBUseF3TL8o3yOJAUoqZ03Ckuat7/NiqMUhTC/6un
	 I9RMvXZIAyuz+YkdCdf9Xrudh9NjHwwiF/68FVUo6iD57oJJsbHJ66aZ1KAU2F8sjwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520276;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	b=vOgWt0/OYx1zCnq8DyPifEpHleRL6lZPME0b4xYtbTnupZpp9STvRDF1MBQ24GDY9cfm
	 J46x70pwSdUtbkYr5lGaZjJLd7WuT6zWN5r4rlV8oUqWHtFYJgP7NpSKzJ2nkTBoxSc4o
	 Vcx6nnjEzh1kzU+6oyV3snY51zskuBSwHJg6cKVb+KTH7ji0ZBLiQLdZvJ3uUD/oLZ3BL
	 fWIhsKojnc70QLogfDiMCnfdrQQc+ogZux2TrUQq2XfxdwNxqjAmJexuRqPiI1/5E3cdo
	 QU0bB+miStNPqvYThoJq+BsRCZuXcmDos9ZvrKeaQlEfM6jRRFU/Lq+3f8I63iqbniQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHo6CxkX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD7E606A32E;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHo6CxkX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797520276;
	b=V0L+Jk5AXCwWSMVPUSfIhX9R0vF5FPQN8Q9z3dNf7El5jrsu2oloBGI/JpT49IbRKfyt
	 waR92YHtJeJjSzlL26jdEf+4AWDUcOkmtxga4J98LI1hOT9sqxHXcH0iXqqyQNM6+4HNy
	 zE2MdqMh8v5n9Bh1ZmYC/JCJsuZHia0Y7t3M/t9y/9I2/94MQaBnGWSi0NF4V/wpRmb6q
	 G1RBOn6IILTrGRSaI44uDatEEuKE7a4pA2A1Z6Vw+8pXSmaowXtuy4XJAMl8IXcte6/Ih
	 l+ZMrWH2VaMjrBVHmgclNNH1YdZldoOj494KIFJAcT9K3X1t4DiSe4ZZq9Ak2pB/vaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520276;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	b=DuQU1pUXcEza+9MrfyJ4rM626sf3zPSM0MVtbTa9bt9HA4jppy9zS4b6I54kjrl6DPQA
	 EOavzAk60O/nAf2nhxfbGrssABfql1SqEvsYOZgmniOgPBXGamVVuUoNjdOXY7rktKc4L
	 tgj2XGwHA87yuFZO/jPiJ7JM6KEFdwgIj1qw4HGBxLeDLkH+DcITj0z6zy41D01b2UzgF
	 06p+F5JoV54gkN1hbb8jpzSwWIM4unZ3dGtwYE/AabWUBUpJQCtH134HKIzSmAkmZ1GoN
	 z3VXMaRkEkns49oeB1knmJcemss7N+NaXjMpxUbD8kIrA3VGw4qSnOaVeNbBhaz5O0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19D5D1F000DA;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520276;
	bh=NdYgPMvxNT19ZR2ur2t9Nrnt/m+B91yKfFtJqG4NmIw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BHo6CxkX0XoTmiEPwhvWxOdZkvc97XPD5AkTXRd+IDzkeONW5/qLylBnBx+h+LrCR
	 emoq9AHfRM3zaYpO2sHvIVaj3qJwsNO/b0tnKuDhJf256pdVqLWDUxQsUVSPTxvsG+
	 jIG2VM1gVL2e2abtrAZsDIboXFLAMTPwVqLHeYvboTq05y5VTBvBUBMsqu1WYdbImJ
	 HmF4kWQjo5sipeBvWGy2yw2NlcSh4NH/K+vJS9WoPH6kN54+9MnXD9DivwoevPFKCQ
	 9FJWDFMbMjwb3T2LrmGHnPjHDKDYRIVCx10TZjmV9tHtqcZGjcdMFMtf36PggZJVkj
	 DAU0lsQxJWDRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C06354D56;
	Thu, 17 Dec 2026 15:11:15 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Thu, 17 Dec 2026 23:11:11 +0800
Subject: [PATCH v3 1/6] dt-bindings: hwmon: add DS1621 family to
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
Message-Id: <20261217-ds1621-v1-v3-1-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
In-Reply-To: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797520272; l=1447;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=LXkdeJbjqf0orYd+lQt0D1ffH69TBSjW1BSapgeg1OU=;
 b=vfPHInM8stjtvWMkDJYImPzoQxvP7alKF36WIPhMH4mYZDNbJzBJ9ZuClpPaCtap9KPGVl7p1
 j8N4Y0rRfmcA8jCqZRbE5in2v8ZgzmO5+cbYshGytd2N3pxvsez8XOB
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



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421293;
	b=yf0HimU++cziMREi4NXyvqO5MkRC+vbAMoVPCist/c38vobZFK7TMt4OGLMAj692OW8Z
	 1jZ4zAlR20JmvjBFIg1QH0PWHqjJEbfY+EHe/RL6+PvoI4EBd+gobW72M2r1WAN7UTnp+
	 40Gt+x8oCEMEQHoiuTYwc2vEJH/d8f2Bx3Rk6+QhsHtuZjWRQeNXRVJCDOQ361vthOqN/
	 wIHzX2t6bG07FCqpEZUEUxE/tZj/LVtq+/Xq8eiVQAARK3lIlRTDlTqDpV+vrLOpWDorR
	 SBD+4q8UB0OxFh2cm13ga1MEPmtHwgjq3/36Z3rQvv05yyPFFwiTXEspPnRMU8SFhwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=v7sZW8cqZn4RBIOUM5BA68PRbEBZ+EAvMW5kGM1/lmo=;
	b=xiZ7+Yr14C8YAya81lJTHxxS+wYA3O6oKUwDitfRXpMxIJfLT8LUh/pRAXkewanF/P3a
	 SdoHn8db3FrGq8J+8WSkPoAbv6NbYqeDvhLgdYftQH8frVgh3ofb1C/c5QLTi74cO32Y+
	 uFawMoxCrOsJk6rV+cHM4BKJDRk6uvPGx1Pzw73b4Y9cUPzO16VXoyQUviE1svZJgQyZK
	 qPouRERuMhDrk4FI1UszEdep6GzifNI2v9/bq3P2cEvPdY0+aWN8cxXR3rE2onnGuPiGI
	 uGFPYRRZyEZbcxeJ6F2yO1IOOAuLPBYZmmX3Rv1vcVUZmUslMrxFqeMcxAN7YrcCI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=I87W9NZK;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5DA606A32C
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 21:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=I87W9NZK
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 1DBBE240104
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 22:54:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796421290;
	bh=v7sZW8cqZn4RBIOUM5BA68PRbEBZ+EAvMW5kGM1/lmo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=I87W9NZK0dVS4BDuJgIx3lsCp67qbbmXhnbjOLQSDdL9WrDSnnaMTTlwBKZYDQrz8
	 YmiywzkVSox/aacRWt8ZjU3qiKZ8277H8cSGa320vK69J+U/obNep07ktmGFThkdSb
	 dSLVuFmi8MexBnd3h1BEdECk2JeyXtBBmyuzoTkMqEk0ZhzL9Cm0X6OWL6PGqaOz9u
	 iVjSTp/AUXla3wvrMgUqsL4uQhMufheg4Wc09ABQRRuCk8+nEADowVaN1j7z3O7AsC
	 iaYDM1kSWh7QnDwhsxBYXO4SWS7LlVC2fx5jPETUzYPXVg3Q8wcnMnFTQCfR2sZ+VI
	 BqNS2iPlvsudg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jh4zF3f2yz9rxD;
	Fri,  4 Dec 2026 22:54:49 +0100 (CET)
From: Henry Burow <koinos@posteo.de>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Cc: Henry Burow <koinos@posteo.de>
Subject: [PATCH] hwmon: (nct6775) Add WS C246 PRO to ASUS WMI monitoring list
Date: Fri, 04 Dec 2026 21:54:49 +0000
Message-ID: <20261204215312.37584-1-koinos@posteo.de>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

    The ASUS WS C246 PRO motherboard is equipped with an
    nct6775 chip. However, there is a resource conflict with
    the ASUS WMI interface.

    This patch adds the board it to the WMI monitoring list,
    resolving the conflict.

Signed-off-by: Henry Burow <koinos@posteo.de>
---
 drivers/hwmon/nct6775-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/nct6775-platform.c b/drivers/hwmon/nct6775-platform.c
index 7e09fd387d96..85677a173736 100644
--- a/drivers/hwmon/nct6775-platform.c
+++ b/drivers/hwmon/nct6775-platform.c
@@ -1291,6 +1291,7 @@ static const char * const asus_wmi_boards[] = {
 	"TUF Z390M-PRO GAMING",
 	"TUF Z390M-PRO GAMING (WI-FI)",
 	"W480/SYS",
+	"WS C246 PRO",
 	"WS Z390 PRO",
 	"Z490-GUNDAM (WI-FI)",
 };
-- 
2.47.3


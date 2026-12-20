Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.18.0.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795341;
	b=FmBocmoCpjAkx/UZnnIs9CVfkNUQ9UFhlAKNiP8mKJvzWO0zRI6mX/trGR0Ke8Ukyiqu
	 j0ERsK89CuLCK1sdgyaWsJSKFUwy76z5CtDQpw7fF5aEkdEwkuh8rbx4OhSOSPLj0LQi0
	 yEN78LGDjXk+p7OJWKpeIrF2z0/9bmbobyVhVlEL7yra6Y3I08Q+B4BJJGbin4cub4gfp
	 jxs9lJpGV+g8uAzkVLZBX/ojfa224kn7+xG0T52Nym5cvnczzQ0DJiTRtHbPnQX/cn0GK
	 FtPtZ0td64xxRzD+vv4eMsefcGB1xOiFdPyMZDQ7uNw7J5s7njix6f+fhCgvjE0gIIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Auth-Info:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4959Irfm7guKybFGtMdvboSsU1bVvqJP6W08KVe2jug=;
	b=PiVR0iskA1sBLkKQolgoMsgqi3mNL0zTSSDf1Hmxq4YEvs1i4dDC1EjFaMo7DmUgrwUs
	 MjYQ//zb/SMLjlQla07bgnOPYrP2UVBVLLi2MpcqQf/IrUaE05XB4faqHBijh/4MIDaxI
	 JFF2uk9iFd3jrUlZ0VoSVbUtsZyKlWBmYi+DtqajSzzRQl9QRNyeSGYw2AlOa2F2c0y8h
	 VYw98j9bP4Fu1pfUKFnBHI2cKjHdEWKbk9N/F7p9sDoabHb5REenk7G7YTOVZPSFQIbZL
	 b3T5hFIZIFAYg3fJCdC9IJFHM8AcWEY2N4DUZdElsuDi+DNN7dp0Ty4Jp1kCi9G8Fsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mnet-mail.de;
	spf=pass smtp.mailfrom=mnet-mail.de;
	dkim=pass header.d=mnet-mail.de header.i=@mnet-mail.de header.a=rsa-sha256 header.s=r1 header.b=0uHiZulO;
	arc=none smtp.remote-ip=212.18.0.10
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1422606A332
	for <linux-hwmon@vger.kernel.org>; Sun, 20 Dec 2026 19:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1422606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mnet-mail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mnet-mail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mnet-mail.de header.i=@mnet-mail.de header.a=rsa-sha256 header.s=r1 header.b=0uHiZulO
Received: from mail-out.m-online.net (localhost [127.0.0.1])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jss772JfKz1sQVS;
	Sun, 20 Dec 2026 20:35:31 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=4959Irfm7guKybFGtMdvboSsU1bVvqJP6W08KVe2jug=;
        c=relaxed/relaxed; d=mnet-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1797795331; v=1;
        b=0uHiZulOHOWmj2Y7GfoDkdHnij9AJo5UaK8tjCx2La2b51mYfMTd7urI/OJ5YhKE
         N8IzV+jeg1trS9Eyf1G0/zoc3IVhq8wO9J6kIUtnO1BRbhpPbzY7qeUDazdcz/1D
         ub5PP2ahtVyT+3pwPDA1ObR+dPeQrQPiPbCPzXjf4eFSMv/wO4U9NThMJxCKQEEL
         ziRbF+Si3bOyzy0HRjw7uv8XhMdOc2v05QU2B2FZL2Xrc4+MQUbNGssKdlsr1lcg
         TRu6Julin/Eh0P/YyLLnH7iLvmDKq+v+rf9IElOEBSzoWUOJwX2iOYhuJRZY3Qrl
         vMLPKsYl8rIlxl8DPcdcfQ==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jss766pHxz1sQV5;
	Sun, 20 Dec 2026 20:35:30 +0100 (CET)
X-Auth-Info: BLLhIYz6tvJ4e/MMVN2p2jk66AeixctvWbk47i3CQL5+luJ1LkCctg3KbpqkFsjT
Received: from HeavyHitter.fritz.box (ppp-88-217-66-125.dynamic.mnet-online.de [88.217.66.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jss765JmDz1qqlR;
	Sun, 20 Dec 2026 20:35:30 +0100 (CET)
From: Tobias Weber <webertob@mnet-mail.de>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Cc: Tobias Weber <webertob@mnet-mail.de>
Subject: [PATCH 2/2] hwmon: (nct6683) Enable fan control on ASRock X870 Taichi Creator
Date: Sun, 20 Dec 2026 20:33:57 +0100
Message-ID: <20261220193427.1011696-3-webertob@mnet-mail.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193427.1011696-1-webertob@mnet-mail.de>
References: <20261220193427.1011696-1-webertob@mnet-mail.de>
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

The NCT6686D on the ASRock X870 Taichi Creator (customer ID 0x1655) uses
the same fan control registers as the B850 Steel Legend WiFi.

Enable fan control for channels 0 to 7 on this board as well.

Tested with pwm6_enable set to 1: pwm6 written as 255, 120 and 60 gives
1337, 763 and 417 RPM on fan6. Writing 255 to pwm2, pwm5 and pwm7 also
raises their fans above the firmware curve, and writing 2 to pwmN_enable
returns the fans to it.

Signed-off-by: Tobias Weber <webertob@mnet-mail.de>
---
 Documentation/hwmon/nct6683.rst | 3 ++-
 drivers/hwmon/nct6683.c         | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index 92df221..9ffbee4 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -61,7 +61,8 @@ It is also supported on MSI boards with an NCT6687D (customer IDs 0x200,
 0x201 and 0x207), where pwm1 to pwm8 control the fan headers reported by
 fan1 to fan8, on the ASRock B850 Steel Legend WiFi (NCT6686D, customer ID
 0x164a), where pwm1 to pwm6 control the fan headers reported by fan1 to
-fan6, and on the ASRock BC-250 (NCT6686D, customer ID 0x162b).
+fan6, on the ASRock BC-250 (NCT6686D, customer ID 0x162b), and on the
+ASRock X870 Taichi Creator (NCT6686D, customer ID 0x1655).
 
 pwmN_enable selects the fan control mode:
 
diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index f7586bf..177d2cf 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -1939,6 +1939,7 @@ nct6683_setup_fans(struct nct6683_data *data)
 	}
 
 	if (data->customer_id == NCT6683_CUSTOMER_ID_ASROCK8 ||
+	    data->customer_id == NCT6683_CUSTOMER_ID_ASROCK11 ||
 	    data->customer_id == NCT6683_CUSTOMER_ID_AMD ||
 	    nct6687_msi_fan_ctrl(data))
 		data->have_fan_ctrl = data->have_pwm & GENMASK(7, 0);
-- 
2.56.1


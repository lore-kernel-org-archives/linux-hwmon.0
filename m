Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078012;
	b=RKrcIwsB8ztFOla6VbiBWbMt2DY9iQ4OdmG4fPqMc4B/gCh0DZqbduJBFM3XhdO7lBqi
	 pHUwFlJxjPoAflEJu/npYu84Rkp9tHVFjqAY4rS+W523dTp6xcE02QWsxexeJGKLk2/Gf
	 hTfU4EbupRSj6DdC+CDj6glbRQoqeAbDQbgR56nShFDZM2QLC+KcSeoE+D6w4kCVPOrW3
	 nbAi3plR0IJe6reIRMgOlabJBmmjxdJ3AjmY1csY+b9MQPBICMAJtMg8iXEmzwmUz7AtH
	 KlQk97WAl0Q/QZIqUwF8b9LROz9yK3jRaLukBI+6Pxgyoo0MPqbb1BQ8sUWdcZtedgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078012;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
	b=kGVl0Jv3CxmB4u3rA4MshRKxc+Tj6XQr288xJbW3JjeiOX/6+RyqYIan4R6F3LTs0xyF
	 gqRLO1Re8FKDwnrGdhuPi91RfAUN/8oeYYKVRF69X8oAQVKjHLJ6yHpAa4rhZM9+6HUuG
	 jPEYEwXa97FMd54eR+/a3j4rBBmIKHLn0iO/IACzZdtRq5n8feto81gyP2dDiaEUkc1zb
	 1eQOEpNRrBzdOxXlv+qGpkFOn2VifLldHz0bm+S4QEkc6ZAL+J91PLSZDPGnAA8DN8+ON
	 X1cg+Vdtax6ifHZv9b5BCON49MYCE24zLcC/ylcMyTkuzTn5kqGlpuR8tA00lxMbnMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WcGci8LN;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851FA606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 22:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851FA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WcGci8LN
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso6768287a91.2
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 14:33:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078012; x=1796682812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
        b=FArvz3seifGD3tpdvmDzV1aIy7o9dOffhBTLUWS9JmcrxCqJ2U9No0L9ej0lqjPWDg
         a9pJLFaJF5xT/taJcAlpr2a8M3U2+IE+a3BX/WT1Kx5ZQ/o7TPMqL+/suN5AHCzSWh4b
         ON+RuJQ4XCuZd/CpsRir0p3iUfs+mTrq8ZmDh/h4YLRJiL+Mlr/yiaD8eAC/dL0ZgVZ5
         az+THKtUGdsVjNxzqEyD260FsF1n8sZe2gj9cMxZAnxZobMM1AKd12I2fIyu2rn/mXJ+
         ej0DQAfeoHpba5z7MYnTqPqnmS0gJLD8BOq17aD8an3PqKx4GvWySNUgnWgQgnZBXpqY
         GzJw==
X-Forwarded-Encrypted: i=1; AL+hErG6Jah4KWmyNrkLh6FV7iC2HGvZ6GQHHVKGD/bzzarTfUMmwTJ7GMOWPsyrQvFFj5Zt2/f1hZBbCC3Lvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/NjUMBWQvwMW5TsDlO9a1jCfzxUJkwqvosQqpovkEXqgWkTi9a
	PMBBSOpLeI/sBj18crKTeHbGMBKB+ytvIcyE3HmCdo7Kqzv+yYLPkoZMsFtlyTMgsb9ehqVeYLC
	ds0G42MBudfj8RUJplIa6EidH7Ju2OBRDgA8/KwbdB3R9zI4mSL6CdvkoPeNQEwbzTKZ8EcKO6S
	48OHYvFg84cg3oJqgcdbUqYQ6LyUj/bXtkP8DMzdAv+nIF+6Jo3LtNbgWavN2LhO+5gGvLHG/Sq
	Sqq0ajrVn6IEH0YGAW4lUk=
X-Gm-Gg: AZFdTZcvb7UGxprQlvY60Nf8TaFC1IUgK/QHARFFBs4XDOI3g80BZ7gAI3OC/RfhHW1
	ZP4oPEUDiJiNFZc23BXRo687ZX791Ca7J3UIVdQz1Gu+yZeZXXUOd3xHTE/KYkiuWGUu+B1Ox/R
	vmnXW8bjIM23clh929/XIW5fTb9rW6r0Ot8fnGVfAE5hiHlCCQIMEdwXFbHAhFSwcnlN+vBKoBQ
	6MEG3Q2DR6xzej9a/SFYw3uvgGA44bDKNOMKW0TWtm3qXeoRgZI3kG0Fja0tFgor+pa8baDLrpl
	F2oFdnWdZmQdsc5M0kwW7Vzx7buRoXcxz3ONYH2AFhRu4jjhRstND8T7qhwsQOfCDDnIEGNkg7h
	9BghrJ1ax47WZxCUDzWnnQbcnxjhcaI7dPnDvPTthg/KBnQfB4xaO3pEVsFtBSEooWMQ3AJKE+E
	2m9iVAwg9nJt/cE6DBw7FZKVEpAfyNPxK+q7Q4a1IO
X-Received: by 2002:a17:90b:5543:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b41c8d9bb8mr34602971a91.19.1796078012002;
        Mon, 30 Nov 2026 14:33:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062eb7cdsm22975107a91.8.2026.11.30.14.33.31
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10891777eec.0
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 14:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078010; x=1796682810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
        b=WcGci8LNGHXdxH/X6XWqO/vjfHeIeCbuLTzhL9TQkroqP+C3u9SYwGaa+vXyKFnD3v
         yFYZ2O0zDdQZ2NLj8m3yuEq4g44A0ORsay5Pkim4Tv4WnqaakUIX4g5CqO5fM2P6W4+g
         kuD1m4XMjOi5TAiD8Gyp+32yVBv22Ig9Qni5A=
X-Forwarded-Encrypted: i=1; AL+hErEps1XWZykvQ6m9+m5fUuO20xwV8K//hwzfa7I2amSDILLyBhjCjbLtbBsI0fsXpg/XRHk7392mS1otUA==@vger.kernel.org
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27130964eec.36.1796078010095;
        Mon, 30 Nov 2026 14:33:30 -0800 (PST)
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27130935eec.36.1796078009402;
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:28 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 2/2] hwmon: ina2xx: add support for TI INA236 power monitor
Date: Mon, 30 Nov 2026 14:33:10 -0800
Message-Id: <20261130223310.2979752-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 shares the same electrical characteristics as the already
supported INA232 (calibration value, shunt/bus-voltage/power LSBs,
alert support, update interval), so it reuses that configuration
verbatim. Add it to the chip enum, config table, I2C device ID table
and OF match table.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: forward porting, commit message, comments]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/hwmon/ina2xx.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
index aa5b39a87622..82598d3fac90 100644
--- a/drivers/hwmon/ina2xx.c
+++ b/drivers/hwmon/ina2xx.c
@@ -126,6 +126,7 @@ enum ina2xx_ids {
 	ina226,
 	ina232,
 	ina234,
+	ina236,
 	ina260,
 	sy24655
 };
@@ -225,6 +226,21 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.current_shift = 0,
 		.has_update_interval = true,
 	},
+	[ina236] = {
+		/* same electrical characteristics as ina232 */
+		.config_default = INA226_CONFIG_DEFAULT,
+		.calibration_value = 2048,
+		.shunt_div = 400,
+		.shunt_voltage_shift = 0,
+		.bus_voltage_shift = 0,
+		.bus_voltage_lsb = 1600,
+		.power_lsb_factor = 32,
+		.has_alerts = true,
+		.has_ishunt = false,
+		.has_power_average = false,
+		.current_shift = 0,
+		.has_update_interval = true,
+	},
 	[ina260] = {
 		.config_default = INA260_CONFIG_DEFAULT,
 		.shunt_div = 400,
@@ -1140,6 +1156,7 @@ static const struct i2c_device_id ina2xx_id[] = {
 	{ .name = "ina231", .driver_data = ina226 },
 	{ .name = "ina232", .driver_data = ina232 },
 	{ .name = "ina234", .driver_data = ina234 },
+	{ .name = "ina236", .driver_data = ina236 },
 	{ .name = "ina260", .driver_data = ina260 },
 	{ .name = "sy24655", .driver_data = sy24655 },
 	{ }
@@ -1179,6 +1196,10 @@ static const struct of_device_id __maybe_unused ina2xx_of_match[] = {
 		.compatible = "ti,ina234",
 		.data = (void *)ina234
 	},
+	{
+		.compatible = "ti,ina236",
+		.data = (void *)ina236
+	},
 	{
 		.compatible = "ti,ina260",
 		.data = (void *)ina260
-- 
2.34.1


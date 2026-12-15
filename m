Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310995;
	b=14Hwx6WOXPAaEyBVKu1m3ZBv0qjveja24dWQxl9/ux7ppw8fjwRLsKGzvoc33ow8Gh8x
	 jDjaqJdhgxu6TSHn0s+MPx0ktXG1bGDbnrUp05xICvb8DFxQq/648zKOsGh7L4dLn8RQM
	 YGY3y1CLozYeOGgf9SKQ/NMPsveRzijrruOZHu6Dm0trzyAhQjaIcxpq1GiBu04pbpdtr
	 NjF7VZEjZ+UX8r+thRtOon2XW5NylAhIZ6MuZnF6o7bRttY8PU1QuIylHamdfM4x1P38i
	 VRlQbzMdaL4PeKoM11NS7JdUbvjVFLDlZNil/+OzTWbdoqEudWQx+pgeoza0dziYEXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WBTUjWsNzEDOzbnyLoyPGURuIDPOC1AVU1PL5M25dWg=;
	b=NfLDcHmVTRwwM7Ev77y4rXdNqDsV+kQmgQUI9ctdbATZNVSVnJVbvx6yZyaQhkHZ+BGO
	 Nj6RohQH9ab5kDlEcKCh+nStna608rsfI0y1bAoPIv/qt6r6lVCSdufgV7P+fq8VVjQj9
	 7dM91Lw+E6+8TYdClBdpozGBXivTpuQoTsdL3jjSZO+8bonkUXF1ipLLD4cgXyCCprkRE
	 NLTGHbrrJFyO+bUbu5PnYm/urna6W37U68uXidw260egqPUKGC94qpd/PLkRUoO/xsk6x
	 uF140iKaf2WpOM8qy4vb8dxZ+FCXX2PNlthrD53yxgR1VJX7U9dOuvgX6kkJddexvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmFLyelw;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A03606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 05:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmFLyelw
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9497a167a6aso83499185a.1
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 21:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310993; x=1797915793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WBTUjWsNzEDOzbnyLoyPGURuIDPOC1AVU1PL5M25dWg=;
        b=ZmFLyelwMPt/ygpnAPbDrxhyBMaw4KiMJgmAMecQErklzjYFsXUGONFL7huwUnWiqL
         mqZhRbT5aSxz1kYRU6uzz0IvKshNuq84J6l2SuMHhQVaBvUxVjOcqORkdWJTSgsRVHv5
         3gly7HWgabgzvoyrmVkklMftEdc8N2iDUV/g8FH8NUqSsra7ldHVJ80Y/shQbtAsnie8
         05IccSvdsGe04XfPDglgFJITMQBaFocDPWmrBuiPhLYt2cgrxt/XwKnpGPWokzDVaZ6o
         EP6dPA/SH5+sJPNuHwUlyxgUGa97baNC6TeUf3btKisXc8ouGoBqHfjad5wUimiiBFvS
         SZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310993; x=1797915793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBTUjWsNzEDOzbnyLoyPGURuIDPOC1AVU1PL5M25dWg=;
        b=c/Hu4+pWPrzbYLTp3VYlmBA7AyJ1ECkyNo0h3YgRiHf61KWQk6FGSCyKgR3BRfScJc
         9kqBPuNj49nCjOplkodq2d3lPMjN/pPKgsdbIABpKfSYzXigRODusGpzyeFWHJ57v2N2
         gpKztJJtVBwgonJDgvpUZ7MSI4vTnl/w91qH3UvpVZU55ezI8mCa57NULD6G8JfSJZHQ
         JFVbKtvRCZO5Nv9V5gDyHq62TSM630At3Jdvor/jpoBlSxFg6m7NfWsr9adzYap34mH6
         PwGa/VQSdPBdy+ANW1a9ZPgxPSWn2lsIgTwHFETFxd09K/G5yQg4q7bC0coPM0ZMAWTp
         5LjA==
X-Gm-Message-State: APuU4Z/NgD+g8gpBoxVbdCR1Yfde1Sf/dZxEzWZRQHIEIu1FIXNlw+qh
	Tf6j7H/RaxJyTwEO6JorsFk5+IFMal45vqNUUEIZK+zWSqML7sE9sydqntwM/+v5+T0=
X-Gm-Gg: AZFdTZdFESbPVnbaMfJgs00RiYyjruGvcygKxxfaTBI084YzBSdFrLzyvNgQ8x9D2B7
	OGHzlwnYZNY6RM6nboG7p4fjUisCka18OSY6zzv9F8dnMV38ZyQJ7hG5Tli1EPFTlReEA4Dkhsl
	PkZTP/SRKhlr5GsgVpLNbGus0SK+JkGiT3LaV8Vy5q4793HlJGlc42AirSqeD9IAd2mAUmC98f0
	3UXfEMaHUjZN2JG3RyekD8iKEj0LZ05FuDWjK9uiqGV9VttO81exWdEDKMazQrhEgc4NkTBdGdc
	MZa2/J46p7El2G+BcYwD8ksnBhZMWW5eBNS5TsCbUOXT6Gb3h5mG5vZVs7MDdqfiR2irASZZaIW
	Ykwx/ZvcAy95t+XwJwp3q53q2Z4gOlsFSfUWnD7eDhhX3IEwmz0ITCb+OL0/TCAUux6oN5QR9SB
	KVl6YcrVLCqxKpR6AGF+dOCEfLN4ckD8GhiifJzAX0ZPa9FfokLykMThIg85R6O59vH4AD7Fm8J
	MwJaqBPmsn2TVCW3VedRa9/DbYo+EcJn+Wd47cSA5naNJ6QkDXB//8Olfw3hr3muyOYlAXD1IJE
	r4g93x9kwUATv/1/No88iwt0liGhZJo5Rw6X
X-Received: by 2002:a05:620a:d87:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-94cad21c3d3mr234676385a.9.1797310993401;
        Mon, 14 Dec 2026 21:03:13 -0800 (PST)
Received: from hogpen-muddy ([67.240.110.139])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ee08e2sm33444785a.8.2026.12.14.21.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:03:13 -0800 (PST)
From: Paul Granger <paulgranger60@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex Micro Plus 7010 to fan control whitelist
Date: Tue, 15 Dec 2026 00:02:58 -0500
Message-ID: <20261215050258.15083-1-paulgranger60@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Dell OptiPlex Micro Plus 7010 needs to be whitelisted for the
special SMM calls necessary for globally enabling/disabling BIOS fan
control.

Tested on my own Dell OptiPlex Micro Plus 7010 running BIOS version
1.39.0, using a locally modified driver that forces the 30a3/31a3
command pair: "echo 1 > pwm1_enable" followed by "echo 255 > pwm1"
raised the fan speed from 1791 RPM to 3970 RPM, and
"echo 2 > pwm1_enable" handed fan control back to the BIOS, which
then brought the fan speed back down.

The 34a3/35a3 command pair was not tested.

Signed-off-by: Paul Granger <paulgranger60@gmail.com>
---
 drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 991ca9fe463c..7c8b170a9a2f 100644
--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1600,6 +1600,14 @@ static const struct dmi_system_id i8k_whitelist_fan_control[] __initconst = {
 		},
 		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_34A3_35A3],
 	},
+	{
+		.ident = "Dell OptiPlex Micro Plus 7010",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex Micro Plus 7010"),
+		},
+		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
+	},
 	{
 		.ident = "Dell Precision 5530",
 		.matches = {

base-commit: 5fa67fc46bb2db7e9279449e4b0ca4e375511629

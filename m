Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995782;
	b=XYhtZUoH37DZBxKjKYlpzvZPGdHsExU89WZ93V2myW/CN3aR7DQ1EZpGJnguASkR1d54
	 WzdFq09E4z4AzvxsYJS+Yob0ocnoEOkQ3Wr1z1qenz2p8SltUK+ZW84Ipz/wp4RiNsMcq
	 r2FxgPlPjcps+uLVtM8t9dgOB3lwWAm1hgEQwE1OKLt3Wl3O0ZRZJ7R+QIisKocO3JwA2
	 CrZEWxzTH+vllJNQHINAoktPwf25jkK6oSHrbwHiz8Jwhj0uDSl2m/eaf9WIGEDpSts/+
	 lFwa8NvxCjSvOszIxvekfC70eFSl8DzJIKZwzWwQjp3pAPt7k7mkmGLNslWzT/7qh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
	b=Led2fR6vtdN4X5LtxT++41guyFhhAce6UISkBKtk1Ez1iY9d7GUcmpB0myCtJNKv1tbH
	 knITH+MXMsmaj1Qh/PmL09niFsb6GGr+X4yLNg6rll98tIHKmPBSesHXdH+lqLQtHgODw
	 fQE6jqyQIL5tqUwNHRwwwBvrv16QcIMJ/q+W4AfGqXfGnCfJhUQH175xomq4LsRcXZYZj
	 HlRUSocRoyy/6p60rXAn5Pu1BMFgVmhQ+I50Qjp1bWAslVyRpbxCl9MwkX4JPvR8b2Q/A
	 w7R8OivfzIV1VcTIGzI9upC16cnd/AcxC42/KMxhKJsYZ2ceoaVEMOO1e6brPEb4RFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDZKExHy;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7D7606A32C
	for <linux-hwmon@vger.kernel.org>; Sun, 29 Nov 2026 23:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7D7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDZKExHy
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so82011265e9.1
        for <linux-hwmon@vger.kernel.org>; Sun, 29 Nov 2026 15:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995780; x=1796600580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=DDZKExHyiV7cpewXYApeDgJHzzCw67ihI13Vsfz+X3J3FyodAmVZHL7/P7gxvAkiAR
         iBgx7yA8WFuX3621Z/SsdI2s3khRw8YoJY2SoUB/fSuY5qJidCUldPgxcufn7rbdspLp
         WgDI5i6l2zt9vyC5Jdz77nXr7rUpRfSjmglJkNQro0GeAxanfLBzFflNEeTo96LvRx05
         38zkJs3q7JsZ7m/FrU7QKO8Sa/Osp4UvJ8lKSEVV9pUi1Q/1TiCBXEnpAVwZOrgSzQUn
         v1bX42+PX3jt0NPy8CEE8/pqfqZ9fAP7gfi+fDBX1tBsLBWqoyuyhWmNd/YuiPagkYNW
         Ultw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995780; x=1796600580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=OecgtG61UflT+a/1kYaEWeTYiATOR5dne5Roa4jJu+tBzY9dldKwBF6ISRtYQPAs7Q
         829PKoMrRC3JJcNG7Ju5pDKWLOOjZIPfnnvyMRb44Qyu4SjwpYeQXgn3R4ItS8InArYL
         9fpXU20V6527BFctG+ftelc9zxrnYJaxMwZGUwGjX8f5JbjDayGVct3m0XhX0xjK6mtU
         pGUbmBqP53sXnW1MIFnkwr1RORt0zjjZ0QhgBCm99qB1Wpsd5Bv7DDzhkIa7FhsyzFs7
         h+E+t97m/LWQFLZzKDqdIRekbPgXZAqInpc5fLKBY3W6x+83JXPk3b/9BfUJAjFToVpQ
         xGXw==
X-Forwarded-Encrypted: i=1; AL+hErHOjllXyxHZo/9Mx4UGz1H0IlNgLry3nWGdtg3E4VC2j45DG6YUirgvLo4l1FFns22HwSbAfzt1rP5DWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+59H1RxsNr7dTgb0epgN3k3ZSI1aZxVQWqD3mk5xQV1N+4GzJr
	FiBD1sCPpiLbtCuxjjOv6xchmrvMwLeqzvwNMYsxCQ/9Wtgqid+C1IS/Fj0LmvqDWec=
X-Gm-Gg: AZFdTZds8PnbBBwAYwnDUSc/XYARY5FD4Pg+odHhjRmHulu35iC2p9Td4R457XQPglU
	SfMVMozCpaHOG94MFtRtMXK3DaoWY6MqQzryXp35Q60DcMnKwgSY0UooKoaOGUWizFbgqxVGT5X
	vljM5LVh5EIuv+AigmQqZHPW2OI2AtBr0F3VnN2R052ZyNLwC183g+uoeM2lZHxCMvG6RQaoria
	HmR7on2/FCcfzPo/XkcUDbuBaS6EovPJCVphnV4tre7sYp0YV+DgV5wIw92TYqbVZw28RNjnwxm
	IxvFIKPV99C7Qop+/EPEiaPAK/++AXC3qMqerQz3wLZsfJVKd7X0RQt1X240D5ATKsDKI1RkOOV
	VnDDyACQ4GBRxp+n6YwIbkjVPTAb+nuYfxc+m5tFewVCPG3qfK2zwglC0BL63hByaxCJm2K1rg1
	9X+CCHEDn8bVYTxaUGMsE9T16u2EZfA7jqqysGgpvVNclwcLsy4/nYfQBKZ/4YbrNk/NUrzcwt5
	+u2YtMkh4SkykVYTheHrLTpMvynsAvozil6NERT02ekCOlds3XWM7ZCS/jwzGVHN/XKcRpyredl
	QLgnPJQHADg8D7QOoFXq7K/6oovfoNrGtTbJ8PT4Hw==
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id 5b1f17b1804b1-4bb887c2cb0mr687036085e9.2.1795995779618;
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-hwmon@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] sy7636a: power the panel only during updates
Date: Sun, 29 Nov 2026 23:42:05 +0000
Message-ID: <20261129234207.138115-1-pmazzini@gmail.com>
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

The SY7636A hwmon driver keeps VCOM on from probe, so a display driver
can not power the panel only during updates.

Read the temperature only while the rails are on instead, and drop the
MFD option from imx_v6_v7_defconfig.

Both patches depend on 5f828ac25ef9 ("regulator: sy7636a: bind to the
I2C device directly") in regulator for-7.5, so I would like both to go
through the regulator tree.

Tested on a PocketBook Verse (B288).

v6:
- resend v5 and v4 2/2 together, based on regulator for-7.5

v5:
- patch 1 only, rebased on regulator for-7.5
- add Guenter's ack

v4:
- drop the patches applied by Mark and Guenter
- patch 1: keep the hwmon name (Guenter)

Pablo Mazzini (2):
  hwmon: sy7636a: read the temperature only while the rails are on
  ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option

 arch/arm/configs/imx_v6_v7_defconfig |  1 -
 drivers/hwmon/sy7636a-hwmon.c        | 35 +++++++++++++++++++---------
 2 files changed, 24 insertions(+), 12 deletions(-)


base-commit: d23ba232a8fefe909aeb9366e3905a95a429ebfc
-- 
2.52.1


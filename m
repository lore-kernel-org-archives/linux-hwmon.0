Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730966;
	b=5ipvycg6KcBjnn6mvDpoRPSxJt7cZh3wpowjA1wfWUVDU+tPlczCLikB+iSSDwUH3LUz
	 zhigsuSTMOHnZhqWwL+OgJXObX81UjckMAiqI+KOXZSHGnKnTdgLOzmziHiGusxYkqD7o
	 mmJCW64F0Jhy0kLdsGloRCYWqBZ+mduG5YMhm496XnbVrma7MlIjXoRMKpNILIxp84W0Z
	 aGasDPm1eOS0L4ABFp807eqUxN66cIbE/LJl4cm2rxLpCg8Qnc6s/V0b9Ahjx3Z5YmHwG
	 nDXcC5JU7GL+Ra6t8gUrtzwuSnnIMVv+IbvfivjQwHDKuqsIQFac7eLXWo/2n6eUZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
	b=xBMwiaLJjYZBEXs0vO72LpbhwNO6w7SM+aINlxdeyeZ/TPno7l1NwDEaOJv+ef6jb/TW
	 k7ZnFXCmiA4/x/ZUIoP24Crn5N3MZPyKeGpqktUx1nswjZqQkCMmbIOw6DpHHEAZEhk0y
	 nxMMLDgQdVq98m4srPycZxqfXWJ1oExwl0hf7N1EKLLRFTAz36fkiXmSvo/Lx3zypxra1
	 JXG36SsXWr8VnZMaePzAt4gYU8iKq9/9nDczGw6of8QSMj0HJIxm38mZnFRV/hiMp3l24
	 HOpX7WdM+QDIaeF8cEoh8lwXOaISUcO01raXd3tNWTIHsyfBRYxFGz3W2OW62OiI4jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfx4vqi7;
	arc=none smtp.remote-ip=209.85.167.72
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com [209.85.167.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70957606A68F
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70957606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfx4vqi7
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c39cd145d2so1121292e87.1
        for <linux-hwmon@vger.kernel.org>; Tue, 08 Dec 2026 03:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730964; x=1797335764; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=Nfx4vqi7+SnYIo8yan07LFNsZ9JtQQOs213TiDiZfQZytMhA5YfPdnWXN2CS+r13d5
         jqasOqOkhUEJdF++0vhEBkgkXuyMKBAHOD7tgfb8IKck8UpX4/G3hLdmXRhbTP2G56o4
         7XT3xWflTH7nhNuE0SOLPknlptPv2ND7GLiypcaqO1mfl3u30Ubfrr7XzTBTWG1kVPwC
         yTUOhR7ODpuY/Dwe7Tk0NCaAt/hNZEbNZSymmNl1PLK53HT+AazB/df+WSXg66ZGdlB9
         wtSIzlT0HxYorVrPn6D54Oo0t6iEVJx4305qSfyQOVKveyyEjwRacCaFyszLZguEqavt
         gZCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730964; x=1797335764;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=ahrZQIB3IYCio9WTq/v0u97VpmpsG8J0jsXziTD7Fe5j3HrCGjEh1l7OkaYkqcBY4f
         ufYvP0m7zcyu/B14FvRAceYjokUB2CMtEI52OLfHSNNhjja0/thDd8bzjYVdxPtW9OIO
         PwF3KDKRR4V/v4FqrXG06x3L/2CWZgrxbmmGCav40uAzMdYhipIwbqPaYRYzfzc7AyoY
         Vi3kZldVXdzZmpRgtzodZtgDNzxSc8OHvWMjsI7yGNT0cvs+wuKfWcg4GsRTxzmR/Hkm
         4leG82mEVCTh232BAwMs75ateTHHlkoEMlChnO+4sT92qPGI7IacM2RqKGLB9eIXr6/I
         CKVQ==
X-Forwarded-Encrypted: i=1; AL+hErGPmWmjvS5/UqZvdvgHJYutDZ7tY7x8Oh6MsFUYfE5ZJlyS4IMbULCow260o+Q/lrUYpkxMkh0ZxsXymA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkl1Lrd1U0agQOc1Covuum/mgG/tx1Cq335E6Nt/IRrTvNF5be
	5fkv8NbqnND3f0O+W+O5KfapYQrQ53XrN5HKMvEfZr8nyud1KS6LKbcGCywRF3BKuJMdKo9kOWp
	ZSIQvabOqdA==
X-Received: from ljgk7.prod.google.com ([2002:a2e:9207:0:b0:3b0:38fa:6bb2])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:1112:b0:5c1:57b9:90cf
 with SMTP id 2adb3069b0e04-5c385f40d3dmr3289387e87.3.1796730963408; Tue, 08
 Dec 2026 03:56:03 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:56 +0000
In-Reply-To: <20261208115556.3427527-1-dbalint@google.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-3-dbalint@google.com>
Subject: [PATCH v4 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

Load cros_ec_pwrmon driver when the ChromeOS EC advertises
EC_FEATURE_PWRMON.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 drivers/mfd/cros_ec_dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mfd/cros_ec_dev.c b/drivers/mfd/cros_ec_dev.c
index 529a23b804f7..9cf85636b7f9 100644
--- a/drivers/mfd/cros_ec_dev.c
+++ b/drivers/mfd/cros_ec_dev.c
@@ -115,6 +115,10 @@ static const struct mfd_cell cros_ec_charge_control_cells[] = {
 	{ .name = "cros-charge-control", },
 };
 
+static const struct mfd_cell cros_ec_pwrmon_cells[] = {
+	{ .name = "cros-ec-pwrmon", },
+};
+
 static const struct cros_feature_to_cells cros_subdevices[] = {
 	{
 		.id		= EC_FEATURE_CEC,
@@ -151,6 +155,11 @@ static const struct cros_feature_to_cells cros_subdevices[] = {
 		.mfd_cells	= cros_ec_charge_control_cells,
 		.num_cells	= ARRAY_SIZE(cros_ec_charge_control_cells),
 	},
+	{
+		.id		= EC_FEATURE_PWRMON,
+		.mfd_cells	= cros_ec_pwrmon_cells,
+		.num_cells	= ARRAY_SIZE(cros_ec_pwrmon_cells),
+	},
 };
 
 static const struct mfd_cell cros_ec_platform_cells[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


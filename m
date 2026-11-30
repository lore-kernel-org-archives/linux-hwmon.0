Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069805;
	b=fwAp6rgoK7AYmcDR9gmYu6fIJYOhlrDHKYZqz/H+ZFWbYejsPlugVSWbC7khpKu1TpBW
	 Jm0bVz0X6CmfJajd4j1zkLFLhle6UVLYLjvqoUDcDVgWu66WmCs+Gy8mzG0xBg52KOgPD
	 LwE4akeUup3WfwBerIXjQmZbFLl7N/Co/kweBpGFV/iRIaH6dhLrJfA4TpIxqZWqzcU6k
	 K0Od7NbQn2UWJJwEfKc/9szqx1MDC1wUer9G7xLtN0ln8qPwVVNmOaFTvsiXP/HkuS75R
	 /Xk2mkT/KbeVh8IWa6p3hwLPXM8W+Xk3F/FIuDP078AQiMwWHqQH2CW8gueBm1lYWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
	b=kwW7sSZbxJ7gPftUlyjjqUpJnMzc5xCJp+ccay3Unup1aAL/DWKFMP7ebPepB2phxdio
	 1HcjXmv5LyQOUVqqAxx+hWEf34ai8H+2GROrBe5Z4eIZ4h6xzwfbHtawvkuWKx98Yj4Gc
	 Z15QfTpinoYzcI6tiWzzbLM5Jt7Y6PszLJETe30y3BFFzcP+Yg4/2NjeycVve2HWY6VOL
	 rXcR2iW1SbWUvD2dXz2DjCzbkQqfVPZcPmyNdyL33KDyoMh87NO5A2xt5/WaAjaBzKXiT
	 YWQQwhAerVjUymvKvrMFvzZW81vSFksNdPepGpJVlBA+HBBdHWbfk+nA1Wn/KUs31Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ipAnpyNm;
	arc=none smtp.remote-ip=209.85.167.72
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com [209.85.167.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6FB606A33B
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 20:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6FB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ipAnpyNm
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c1ac335922so5542051e87.2
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 12:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796069802; x=1796674602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=ipAnpyNmeLNRNfq8AAE08Kj0YNgxXOJu3laFqAXNcPVEo8FsuCk4vMoPrLH4Tb8YdF
         mO8TXcsxnAMiygAyg8o4OrNpsqcEON8+4Py3tfpUXQctJ64fbrw6gQHsj8U9gO8w5WPq
         8/WQ4ykS3ljgG1vVnXBEQczSNZBnwUd6yJbu+nFXkQeo0UQ4ypqLjH+cF+eC7EY2s1lk
         memhRd8mPTL3wrYEVP0knsoDzSRjfQhhdfjK6ZgdHx2UJAVTeWBJabXydHzzbqHIt72t
         XjjxjYEtz+f/FEPjALy7KqYFvgGLVLLLBmJ4L55SNk9dMAI0O93tAfWiwIJI2rGKDhpH
         h2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069802; x=1796674602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=q4T1/KAbrSdCA9Vm5lcTgkfjZHeDqNWCxhEglXS2/WB5ZdXJ+IZn1M6hNtP5XI26jM
         kOZ8tSPmxPn4PtqXTQCC0kVAgzP8qjVxohenQK9cc4vQNmk6e+NXrqWzXILz5k7eqTom
         9v19sNRUiBF8Jl/RLWG1sAAX9/Y5mqQhlEAjwcb6uQrnnTLtV1CDLJxdbjxIXpMCj73b
         d6MRSG8DMhuBBlE0V3qr4BJ2GS2IiJOwJp5J90aroZXcNd5t7KBhOcvFcHFBSQ/29vee
         59YNPO29fcF9u3js2iqkbVRE9pQ5cZisXaq4BHppBr9ym5mjlkIpJhxYKV/jTub3FHcl
         h9wQ==
X-Forwarded-Encrypted: i=1; AL+hErGgOV3a89nwNitg4HRtci47jziamJ4R+e7t+5AkR1rEgiHjSkCtrjQy0LATSLke+hyPO8I6a4nOyLuXuw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/crFOspwVf4z7BPIfaBgvuKu/xJkD0xPLaSIsu6Xl7sXtM51rE
	NpxefS9yQtoQtjB/ASRHVyTfbT0nYWa7Wazb/rQnA/7bwS3YgHXjDS5MOTvvuKpVMYkDqSesU5Z
	3H5QHkXcrMQ==
X-Received: from ljhz10.prod.google.com ([2002:a2e:964a:0:b0:3ac:e261:f0bb])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3d0b:b0:5c1:5bc8:ddb9
 with SMTP id 2adb3069b0e04-5c1bc8215b4mr9646287e87.33.1796069802269; Mon, 30
 Nov 2026 12:16:42 -0800 (PST)
Date: Mon, 30 Nov 2026 20:16:35 +0000
In-Reply-To: <20261130201635.3600292-1-dbalint@google.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130201635.3600292-3-dbalint@google.com>
Subject: [PATCH v3 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Daniel Balint <dbalint@google.com>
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
2.56.1.911.g883d8bcb20-goog


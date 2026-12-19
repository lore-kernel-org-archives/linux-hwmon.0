Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646484;
	b=eoOrUEmP00A4TqUpk8DlZF6ER7DxGPzbI14aWJf/D1EHHFdxIVT+K6kvRrIlHsc0EyUC
	 +J5i/zq570EhB3XxYcpZB1xpMP/xoKNZqD0o2QU0jZY51zqrI5cvGpTlEdMj65tJ5Gqug
	 QkXW6+9MPNyebBDGilvWPhBbtfWeyQms/nFuk1gQTRy0qjEQpGDJs7p7VHIu0znmD9bHL
	 tqZttIkbrn+S3jsnEZmWZ2qJiYA2adYMnWqwfc/Btqvtcr9gHhnvQVu7WHsvKbSkIS7At
	 mYj5KTnZuQuAEd35WFqcD8m2toqoOpBAufV7/hGLU/uzdZdLGCC/HnszVZpWhHljciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+soOs4lVUGk06jZrCJPCA5nPeKNWkuld9bnJ4z0/X/M=;
	b=QUZqx8MIjtiqQm5xDa599mNltfmf6KWXwEn8XSjfJOl/o80CNKO6XsHYB68moQNtnavW
	 lK3lW6+6PmZT1B1kLEnmI0eukUd0L7dRMJ/NZeAjMXXMEZB57Zpuh2vs3/YsCH1dYqw7w
	 lrWUFsPCSBGj7EHM80KDwXFWJS3tsq2g2HQCRpgjdw7unBuJZzL0fCDVjLDDiYtQZaSLr
	 8nPt/N3wZVFZ42Xn9FtTU+6iKJtqO9/NeXgUIxHWWjnR5xgPU7F87xPooLOgvAdmitx1m
	 oD8cQXjo2w8WPAuZPm1G0yVtEz8gbB7/HVaBAT4uWWKqzONHB2csbNrYaF8Y8HcYCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JDVg2vZh;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A86606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 02:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A86606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JDVg2vZh
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41b099809so2001878a91.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 18:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797646483; x=1798251283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+soOs4lVUGk06jZrCJPCA5nPeKNWkuld9bnJ4z0/X/M=;
        b=JDVg2vZhRbbklQGWi1WlPRZTtGH6OvLWZrVmpsD3FrnBVx7423kCFP7iJlLnAMZUPz
         0ypC70VZ9fkjiW01Ec1QZUJTJIALWODFi94tU4VixV6tamJm7vpMboyLT0+t44veOmTH
         ptXTYVL00UfGwztnK6MJqGUGigZ7YZVsGVVbIx+vf4IVqyqnLfsN/T5eulvWoiH+VisP
         XoCgQ3rlpMy2F7iwEhHA0nKRPAJ6ZtuHhfmUYE3Uag63LR1s9G9FJWrUYDUdzhaeEpXu
         Vd/+ztaFCqgXJwcGrVxNWSCRVkjFbA8x2iU+t0iwvz2bPZoL5rBTlmMsBEVZPP3ryd/C
         3iXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646483; x=1798251283;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+soOs4lVUGk06jZrCJPCA5nPeKNWkuld9bnJ4z0/X/M=;
        b=2XU3AeeQhHmxb0LY4Bf8OtyyZnFuuSjw+QFg79n3Ooe8F2XtwkTeC47hlwS/1W8H2Q
         9fJYZhuR30HUmvODv3wfam9u4tGwRPVcao4nrB2HLvpEy2gIHKVw4WGO1qA01WE90/tV
         8KT9VO7vtlzyvnQKu9rSvA0w4r8VlpvReK2ERLFe5krUULAsVpITsCbk2OkFAhxM9EHG
         AQRCGiEERcjtAHEtUKKWJ1aFd0NOgt8YfyncpzM84jfj+0cP+pwOE36Zm8QnSkqRXrTv
         GtUkjMW33n6eWLXqWz97nQrdtdpWPhr9RSyv/H70ICOidukkMRoe8GzZ57oknDMamBg2
         sXlg==
X-Forwarded-Encrypted: i=1; AL+hErHDKa3WzSAH3Pj8O1QMCIVLXgsreEDenczST7BPhX4vChAOIuktsHVjma7PmXF+LRVd/NXv6o3Qi2ozNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmyab11JuId5WzAEgJDqD+UwMOxXRfNa4cZ38brOmWN2qkZtoO
	Z5wBS32mTjHRN1hA1c1uhfxFZgo4FOqgCROeOk7eCWFOtwsxUZzWj071ClnmbhOQzVUh0n/Vy+P
	72w==
X-Received: from pguo19.prod.google.com ([2002:a65:6a53:0:b0:ce1:55dd:9b74])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:35c6:b0:3b9:5b16:8e00
 with SMTP id 98e67ed59e1d1-3b9b35f176amr394771a91.3.1797646483017; Fri, 18
 Dec 2026 18:14:43 -0800 (PST)
Date: Sat, 19 Dec 2026 02:14:31 +0000
In-Reply-To: <cover.1797645133.git.akorn@google.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797645133.git.akorn@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <ffe3912bcc9b79ff2ac4e005c3d8389f6975bdb5.1797645133.git.akorn@google.com>
Subject: [PATCH v2 1/4] hwmon: (max20826) Mark pages as virtual in direct
 addressing mode
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In direct addressing mode (when st->client_b is populated), max20826
addresses Rail B via a separate I2C client and does not use PMBUS_PAGE.
However, max20826_setup() sets info->pages to 2 without marking the
pages with PMBUS_PAGE_VIRTUAL, relying on its own I2C callbacks to
avoid pmbus_set_page().

Mark the configured pages with PMBUS_PAGE_VIRTUAL when st->client_b is
set so direct PMBUS_PAGE accesses in pmbus_core do not issue unsupported
PMBUS_PAGE transactions in direct mode.

This patch and commit message were drafted with assistance from Gemini.

Signed-off-by: Arthur Korn <akorn@google.com>
Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
---
Changes since v1:
- Added Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>.

 drivers/hwmon/pmbus/max20826.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/pmbus/max20826.c b/drivers/hwmon/pmbus/max20826.=
c
index 47ec2be..7806856 100644
--- a/drivers/hwmon/pmbus/max20826.c
+++ b/drivers/hwmon/pmbus/max20826.c
@@ -784,6 +784,9 @@ static int max20826_setup(struct max20826 *st)
 	if (ret < 0)
 		return ret;
=20
+	if (st->client_b)
+		info->func[RAIL_A] |=3D PMBUS_PAGE_VIRTUAL;
+
 	ret =3D max20826_set_vout_interface(st, st->client, RAIL_A);
 	if (ret < 0)
 		return ret;
@@ -835,6 +838,9 @@ static int max20826_setup(struct max20826 *st)
 				     PMBUS_HAVE_STATUS_INPUT | PMBUS_HAVE_PIN | PMBUS_HAVE_POUT |
 				     PMBUS_PHASE_VIRTUAL;
=20
+		if (st->client_b)
+			info->func[RAIL_B] |=3D PMBUS_PAGE_VIRTUAL;
+
 		if (IS_ENABLED(CONFIG_SENSORS_MAX20826_REGULATOR))
 			info->num_regulators =3D 2;
=20
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog


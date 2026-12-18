Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607788;
	b=ut1N9rZg9d/RKSCJXczIlj8U/DJ1S63gM0Jqit8DEJckUyqQpjQh0gvzkKsquZ4qQ71D
	 A8tJn4rpESdbc+Wv2UUutp23x0YhJrAOhIk+dRnZ6P4GhPlFkdDqPVy2JKii9kZePRLrH
	 5vWTB+LiWUP/fD5dwr4j8hxJiSpRud6y7+xjTOsuOzRDBUSJEKkThnUpu2U+ttJDUf4Z6
	 ARaAkirSBLfeEWbkQbX8P/ZHLvNweYEvxK4o+fTEsTSNhTEKAsvjJ85Qa83nnpWFpEHGc
	 9gSGKFISU6w8vLmG3MQ/sJ6tzFfB9zguqUXX8p++DKknQAud/5f34Qt1CHkPfQ+ccaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
	b=J/VR9gxErl1jJZ4Y3GQbMJl75F/lJS9Bx5q4Bxtb1zyTObDNhj9j2mmgU7v2PkgdoaOt
	 0kcz2Fl37cwb08mU8bJ55uHMPxDmCdtqwNFmj3IvWpvSqpHUS7zUDsa2YeQfK88q4P2xl
	 YeNs4CBFTgmm4ENxsn9uhkrLMlN8H7X5rQLID+97sD+ipXlYeRpnbMz8jlgyQ2fvoNEq8
	 y4hH4rS4ZDYQWVfp4+uBEdgAmHyGJkWMGdPxvsR+gfxKwcMvaEVBj8/jQoblmuO3KZmSD
	 03iXI3a5Oy/8TgEbOIYYHJ38m9YDcMwgj3XK98N2vRE/hWXcMH/QatZyHBXNrAxcJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iDvLeBpZ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE34606A687
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE34606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iDvLeBpZ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1259058f8f.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607784; x=1798212584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
        b=iDvLeBpZ3dwcuVQ10Ne8CgAue5ido2k57dlL4BZJp6s0awJp5JubuJCxDWxH1HeGLm
         oOiU3p7XM28/lTgQxuHSUmotMPAdRjq2zTnDb61qySnTRAOSFkiIarmNxgIKZg9hRb4w
         8/XEMSR++XyMtsV7u7PZ6Xf8dLFRisys0nUrq6MVTdmWwxLto4ytKmDtqRvHUA+DCvvk
         El+g0mNQVxoFi04zwmKxernA3JZc1kS0W8Ib6Dlx38Xx/wME2sW9BJCaLDcEi/WCF7dv
         i72fdYXROuw5jPfbHHWikm7r9nFGLcodrhVtHG2TUkVLyLDAD9jfm+7XWLNIPOYHVlFo
         O3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607784; x=1798212584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
        b=Y24q9hofnuVgnSgcaeuYIsMHJ118Q+0KLn/mN1I3eLhyMRweXIvFyIkVdVyVZMxQz7
         8b8I8QlIGsyebtOvbtDcPfpisYfCckAftQcFH6ukJa0DzacAkmLKBFOMBs7dzYcA/EbD
         yT8Yv6hiuAkZvU1jvB+CGfl0jLWqnuYhcgzZJH6TkH5Uhzl4JTm4fvy4PeEwlBYlGvEw
         0w0sgzYEPOVc8QDxyp3fQ2gpeTNnbdWiwuu0+vhS2QoTzObe+QYSDAq1qAkz0K/bOqeT
         1gUt3erVQIKFEeJqdfGQqZ1XRhheq0xI8O67ElyyP4IC74OeB30UWqN9BjFKE5C5W3f7
         neSg==
X-Forwarded-Encrypted: i=1; AL+hErHBP4YURjtpL0z0n1EuJ7MABqPh6xv/os1iIJq7NwSFiBnWvioKdTsKWoANYDkmceZ4YYPiJQx/Pi7/yQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgygvcY3TquQwH0sxIewd8S9awmkaYZEf54TqdWS3jSSK9cnzj
	LYbeoH3ZiS0KNCOGc5mZcZ6i3W7NL3JENZuTdAH4OXvT39sVCBhCel+8b7/jKS/V+a0=
X-Gm-Gg: AZFdTZcYX6QxkL9B+s2B4fdxuncK+fIF+0ri3NkdBqG7iBraKCzBP5rJKvrVXMXgZS+
	+zIlS4gbCEOGngVqjgYgVgNfbRPuiIjZcaqBDgEuB+J2v/D5tEG/bfCVhHz/PC6xCAJlJFH5n2R
	ka83mVGVXydiDQNv6tn4B0GO+Nwc8g1pl+PPmym3k3MlcySxjaSYgoTFjS9o8URG4mTLgdZcDsc
	7h4EjD4wedpMDViSPQ3RnoN6FGmy6PzCDDUfPxbnIdDNDoMPL1+G911cRRl6G+D97sz7kHjqWBj
	28U1/P47paP1UHmryjg0KfILDFiEohz5UY/AUsyY2UqRjAaJ+ozXBNNBgxMnbqL0p0eo2pdtKp/
	vsCl5Ux+lEhRwmnLntEpfgAcshLB6/Bi4RK4DvAnNNUUb9drRN8fAMdjAblKbBWg0AdkyHnTYTv
	DlcCsZs1HzHXLINsE3sG1k6ynUxjtwF3qEjdHtJlmKlqGduSgwDIBtLIJnCKtjyVs/D8yYtF7mE
	fEERvghQULha1waQGmJGNfzT4K39d/Yp4MTea8p1r9yW+F/s90i70MJop4Srtkg+JXsbLz2Dcgi
	nQEUTxDTFrHkLy+nqMUjbbg+G43Wq6Ur9O+EQP6N+OjfP6VZlVv0WHpspTuSR8Zv27n/EGIE+Un
	r0AWi77+tzH+DYWhtZYQzLVjk0iar7/ON46H9hw==
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr11987441f8f.39.1797607784113;
        Fri, 18 Dec 2026 07:29:44 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20619088f8f.33.2026.12.18.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:43 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 17/20] hwmon: (scmi-hwmon) Use designated initializer for scmi_device_id array
Date: Fri, 18 Dec 2026 16:28:13 +0100
Message-ID:  <465e71d967635938985b331d9ccb0f137ed7c780.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=755; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=d03GCXzwCyltT5P+rpQCdA6X1yt6ZK3q1mbBsUMFFxY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVE2FcESIMnwbpaI3M+hjiW/2LxVACFKWvKej lWfsEZUxACJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRNgAKCRCPgPtYfRL+ Tgc6B/935p2j4INdMEipTLj6U6kbCrJZCeaJ2fRswXCC893nxwCIBzgH42IpNT7dxkz5fS4iBwM WSfsM2Bm5tco+32kBVfbzxCqwZzLT/JWf5xbIMv2RCidj7/a9GJWRpjDloLqB16WFCwjaYUqFzS 5k4oGxQneDNdTXbCxcgEh++MfLEc6EZm77UZdfNESrVI49xA3ZwIaXWoP+hkQySD5DxlSA6nO3V gCDWCpKyEq9EPrSNEF1DdjAX9tJpAoLZlMCQ7Tp507hWZnlRLIqbzypwHhtw4GoN3jy/XT+u6xi 7KtV8ppeN00wU3eRTkYI4uNRxeMLzqBP+RQ8zVuuqeou/UQp
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/scmi-hwmon.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/scmi-hwmon.c b/drivers/hwmon/scmi-hwmon.c
index 9762b296e3cf..f4937dca354c 100644
--- a/drivers/hwmon/scmi-hwmon.c
+++ b/drivers/hwmon/scmi-hwmon.c
@@ -370,7 +370,10 @@ static int scmi_hwmon_probe(struct scmi_device *sdev)
 }
 
 static const struct scmi_device_id scmi_id_table[] = {
-	{ SCMI_PROTOCOL_SENSOR, "hwmon" },
+	{
+		.protocol_id = SCMI_PROTOCOL_SENSOR,
+		.name = "hwmon",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(scmi, scmi_id_table);
-- 
2.53.0


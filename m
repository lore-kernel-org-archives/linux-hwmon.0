Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468506;
	b=X9xaMOpFP8BOibhJJCugreEpDLD+sj2DofLN0YRz4YCM+1XG0mbh43fucjrllLDBf5oL
	 Qd0HxCNmtC2s+PnqTO7C3X+yr6kPqq/M8YMiqvUfo20eHJRofX85PWAHZLgP+veEmjG7M
	 FHxDlVaEYWTHCmLd3HdYvRqtiAyCrqG4/IU4S//viyH+2+SSlxn+Z5jHC8pVCwkEeP339
	 f7Y+qzCC19TCpOT753VnuzN0X/6FeyaMuqOgr7/z0oNuWjrl6TuJ8QUptv3nKoVadnsLU
	 Wkz+Xq4/rTtgcmzfFypqt62A/wc6EDs/BFDBA3AIw4jdATkm0rkib1ycgatF8j3gaYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
	b=ImG359KV5zwZIsRm3/zCI3Qb1oB03MvruEqIh7dRMYAWaTTgR2JFxBxRwXFKVTllpCI7
	 fRziH5w3IQl8E9eu0Qzxvx3PEv5TQjn2yAE8YZdv5SQnsUsn4kUH1rQtqq1vZdshAG42t
	 ikBx4BHVTRxJ8blFByjdKhu9enNaVphabXHVFL9KJfCFeMkD2MRLQBv2G0mV/+bqDBjBJ
	 fNbrRUsCPNERun/VC4NgpKSqyj6nJcv4aCnDGmm2m5bLFkovLrWOS7u9QsRKs6mToSf4z
	 w8tzl2M8hVIZ8bU0eh34oerQ5hcseckmH8XUBchNyHNfiyk8zvpGqJ8zOd4WqHHhqPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD9A606A682
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 14:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD9A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd84544573so36383765e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 06:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468505; x=1799073305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=GNMZhk13txI2t4l3JXBXMQitT2Ofo2k7/v2kuyKXZ9fXQEj3RM0GxhAIj7EU3sseDQ
         jZBnKk2MfnGZuXjY26dWj6ej78obeaeLrL7rKQyVGfh4zHU57hX6t6SmpUJg3upcvANE
         rF38jujCtm52HVXCRm3C35eqCwDwHNGygHpsnbSyY58vfToVLOH9vHSu3bbS16WV3/WK
         fnHB64aA2IqyQ6a7vRwhpia4TCoVGs67lFv0dD/zXsidm03p0SvULvrNHloaA8DcatSV
         CuN5L/8HansxCYpH5J8v1ezPKckKE9S/h5QMSE+2Q1Rh7Vsx1yXDVcL0BzwWF5TVd9ZN
         aRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468505; x=1799073305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=Sno5hQgYSUz8U1XeFB4UBaku76TSmiV0W2hwgply/bzS8rQ26UHv4HT6Vs8XWA1Zpm
         pLf0XAY7KKxdKv/hbwNTDOqQMGJ8LtKYzM4ZZ5SCcePg/odNcOGIWPaiNSsNpo+CR5oj
         cNlHsOzZpZcV37e5dUp2gam5BV0dZ/Npe+g8Pk2ISty2wyCwlxUjaQMhC/50vt9HVuFI
         oJjrwzLUtJPFRsS73TF2S4DFXZBST6uU19+ZFRhPqt59NV1I26HGa6gSQ4EJLcI6BADG
         xGn+XfLqhB6sAquXI10Gpmi07K2iSiuejSljB8pyZ/ihlauxl+lnN/CEsV8kKOYGKJhy
         D5mw==
X-Forwarded-Encrypted: i=1; AL+hErFBrufONkesQI/OcQhA4khPYY7T1711tqBE8xKI7yl4oaNIoFVKg/Z9vbGs/WpMKO+8zKGOJKGd/bfy9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXRh7AANOTthV/no74nkIwZLyJQC6hii8ID/BYQaVFT1jDGCN4
	eo5KXSmM2k5yGPb61HoM/9ZtKkMxvtp6nUtv1bs1SR5JsZ8g99Xt+H+P
X-Gm-Gg: AZFdTZdQUUzKb0+rJQL3mKmLRIpdZczA565z2y19RsQp25YVAGr/Dm7WxnKwK9eYaF2
	9EuuJbYBgZMW19hxmqWCLDCCpRQblnTVUfwpCXHsBcTeOfzl+tg7lUsQfnudE9uCE7T16Kp7I0C
	+Om/xOaKtWt0uJR5K+CoKQVIsYKByQusY/x9aMwRegtWtFdcmn6Px5kOSXLdJ8XCGij0iOxK1OI
	nEnQjOY79eQGplNJ+yFgBEW8+/l6O9I9ndbJ/dYqLR7ODeO31KMVdNN9m8HxxOTN33vGNiT+ogv
	Gu08B5GJwAc+IVaQpOPbXkW5OV1Txomz3Ksrv5a7aj5cruXceLGnaUaKvvY3pyrGAUZ64r0ay6W
	UYzZj6ijOIa33eGw51n36QuGLvSOJ+JIx8yCuA8lByjty5iuBMqD8ypabfm9/LXdjI9PuuQnHUR
	lOovMB7YC0M2uZfW+a5oHtNaQJnCOAZhRf0tomWDAHaxbxdNK4/nTlCCMZnhtRxjoxMQqvqK7LQ
	UhMLtZn5gwRZhCuE/ZD6OfDg6P5lQF/YvGqZlofrIu9gcUgZ0eUv/nTWBGT1nlEsMNMSzxRyRMt
	dVMVg8ckmSOEPGDrCcLoaHyBCRX6GhoTjS3HMqxO/t3LS6VlDbuDtwznIJpCd+YbVioRpBTz0HK
	/MtQxTnLlRaEW9c0POcisbTjN5plkKC2MeOiywLRR+n/CyRbnsEugGQyKecu9E8koMhyw9nSE6n
	7XpGDC6EYUMAXh+jTspNtUEwPiB3QisWyEY+vhKKK5FGx5DI8zm8BdXHA0IzyDENg9VKZv5Oi9/
	KY=
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr290047885e9.35.1798468504748;
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm663236195e9.15.2026.12.28.06.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: linux@how.dk
Cc: carvsdriver@gmail.com,
	corbet@lwn.net,
	derekjohn.clark@gmail.com,
	hansg@kernel.org,
	hmh@hmh.eng.br,
	i@rong.moe,
	ibm-acpi-devel@lists.sourceforge.net,
	ikepanhc@gmail.com,
	ilpo.jarvinen@linux.intel.com,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	mpearson-lenovo@squebb.ca,
	platform-driver-x86@vger.kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	xy-jackie@139.com,
	Sergio Melas <sergiomelas@gmail.com>
Subject: Re: [PATCH 1/6] platform/lenovo: Move Lenovo platform drivers out of drivers/platform/x86
Date: Mon, 28 Dec 2026 15:34:49 +0100
Message-ID: <20261228143449.1543042-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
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

Hi Peter,

For the Documentation/hwmon/yogafan.rst change:

Acked-by: Sergio Melas <sergiomelas@gmail.com>

Thanks,
Sergio
